import 'package:grpc/grpc.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:bcrypt/bcrypt.dart';

import '../generated/auth_service.pbgrpc.dart';
import '../models/user.dart';
import '../data/in_memory_store.dart' as db;

// In-memory store for invalidated refresh tokens.
final _invalidatedRefreshTokens = <String>{};

// TODO: Move this to a secure configuration file.
const _jwtSecret = 'your-super-secret-key-that-is-at-least-32-chars-long';

class AuthService extends AuthServiceBase {
  @override
  Future<LoginResponse> login(ServiceCall call, LoginRequest request) async {
    try {
      final user = db.users.firstWhere(
        (user) => user.username == request.username,
        orElse: () => throw GrpcError.unauthenticated('User not found.'),
      );

      if (!BCrypt.checkpw(request.password, user.passwordHash)) {
        throw GrpcError.unauthenticated('Invalid password.');
      }

      final accessToken = _generateAccessToken(user);
      final refreshToken = _generateRefreshToken(user);

      return LoginResponse(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );
    } catch (e) {
      // Catch specific exceptions if needed, otherwise rethrow as a gRPC error.
      if (e is GrpcError) {
        rethrow;
      }
      throw GrpcError.internal('An unexpected error occurred during login.');
    }
  }

  @override
  Future<RefreshTokenResponse> refreshToken(
      ServiceCall call, RefreshTokenRequest request) async {
    try {
      if (_invalidatedRefreshTokens.contains(request.refreshToken)) {
          throw GrpcError.unauthenticated('Refresh token has been invalidated.');
      }

      final jwt = JWT.verify(request.refreshToken, SecretKey(_jwtSecret));
      final userId = jwt.payload['id'];

      final user = db.users.firstWhere(
        (user) => user.id == userId,
        orElse: () => throw GrpcError.unauthenticated('User not found.'),
      );

      final newAccessToken = _generateAccessToken(user);
      return RefreshTokenResponse(accessToken: newAccessToken);

    } on JWTExpiredException {
      throw GrpcError.unauthenticated('Refresh token expired.');
    } on JWTException catch (e) {
      throw GrpcError.unauthenticated('Invalid refresh token: ${e.message}');
    } catch (e) {
      if (e is GrpcError) {
        rethrow;
      }
      throw GrpcError.internal('An unexpected error occurred during token refresh.');
    }
  }

    @override
    Future<LogoutResponse> logout(ServiceCall call, LogoutRequest request) async {
        if (request.refreshToken.isNotEmpty) {
            _invalidatedRefreshTokens.add(request.refreshToken);
        }
        return LogoutResponse(success: true);
    }

  String _generateAccessToken(User user) {
    final payload = {
      'id': user.id,
      'username': user.username,
      'roles': user.roleIds,
    };
    final jwt = JWT(payload, issuer: 'com.example.internal_api');
    return jwt.sign(SecretKey(_jwtSecret), expiresIn: Duration(minutes: 15));
  }

  String _generateRefreshToken(User user) {
    final payload = {'id': user.id};
    final jwt = JWT(payload, issuer: 'com.example.internal_api');
    return jwt.sign(SecretKey(_jwtSecret), expiresIn: Duration(days: 7));
  }
}
