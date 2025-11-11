import 'package:grpc/grpc.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:internal_api/src/services/auth_service.dart';
import 'package:internal_api/src/services/rbac_service.dart';

const _jwtSecret = 'your-super-secret-key-that-is-at-least-32-chars-long';

// Define the gRPC services that are exempt from the authentication check.
const _unprotectedMethods = [
  '/internal_api.AuthService/Login',
  '/internal_api.AuthService/RefreshToken',
];

// This interceptor will validate the JWT on all incoming requests, except for those
// listed in [_unprotectedMethods].
Future<void> _authInterceptor(ServiceCall call, ServiceMethod method) async {
  if (_unprotectedMethods.contains(method.name)) {
    return; // Don't check for a token on unprotected methods.
  }

  final accessToken = call.clientMetadata?['authorization']?.replaceFirst('Bearer ', '');

  if (accessToken == null) {
    throw GrpcError.unauthenticated('Authorization token is missing.');
  }

  try {
    JWT.verify(accessToken, SecretKey(_jwtSecret));
  } on JWTExpiredException {
    throw GrpcError.unauthenticated('Access token has expired.');
  } on JWTException catch (e) {
    throw GrpcError.unauthenticated('Invalid access token: ${e.message}');
  }
}

Future<void> main(List<String> arguments) async {
  final server = Server(
    [
      AuthService(),
      RBACService(),
    ],
    const <Interceptor>[],
    // TODO: The auth interceptor is temporarily disabled for focused testing.
    // It will be re-enabled after individual service tests are confirmed to be working.
    //<Interceptor>[_authInterceptor],
  );

  final port = int.parse(arguments.isNotEmpty ? arguments[0] : '8080');
  await server.serve(port: port);
  print('✅ Server listening on port ${server.port}...');
}
