import 'package:grpc/grpc.dart';
import 'package:test/test.dart';
import 'package:internal_api/src/services/auth_service.dart';
import 'package:internal_api/src/generated/auth_service.pbgrpc.dart';
import '../test_utils.dart';

void main() {
  group('AuthService', () {
    final authService = AuthService();
    final mockServiceCall = MockServiceCall();

    test('should return access and refresh tokens for valid credentials',
        () async {
      final request = LoginRequest(username: 'admin', password: 'password');
      final response = await authService.login(mockServiceCall, request);

      expect(response.accessToken, isNotEmpty);
      expect(response.refreshToken, isNotEmpty);
    });

    test('should throw an unauthenticated error for invalid credentials',
        () async {
      final request = LoginRequest(username: 'admin', password: 'wrongpassword');

      expect(
        () => authService.login(mockServiceCall, request),
        throwsA(isA<GrpcError>().having(
            (e) => e.code, 'code', StatusCode.unauthenticated)),
      );
    });

    test('should return a new access token for a valid refresh token',
        () async {
      final loginRequest = LoginRequest(username: 'admin', password: 'password');
      final loginResponse = await authService.login(mockServiceCall, loginRequest);

      // Wait for a second to ensure the JWT 'iat' timestamp is different.
      await Future.delayed(const Duration(seconds: 1));

      final refreshRequest =
          RefreshTokenRequest(refreshToken: loginResponse.refreshToken);
      final refreshResponse =
          await authService.refreshToken(mockServiceCall, refreshRequest);

      expect(refreshResponse.accessToken, isNotEmpty);
      expect(refreshResponse.accessToken, isNot(equals(loginResponse.accessToken)));
    });

    test('should throw an error for an invalid refresh token', () {
      final request = RefreshTokenRequest(refreshToken: 'invalid-token');

      expect(
        () => authService.refreshToken(mockServiceCall, request),
        throwsA(isA<GrpcError>().having(
            (e) => e.code, 'code', StatusCode.unauthenticated)),
      );
    });

    test('logout should invalidate a refresh token', () async {
        final loginRequest = LoginRequest(username: 'admin', password: 'password');
        final loginResponse = await authService.login(mockServiceCall, loginRequest);

        final logoutRequest = LogoutRequest(refreshToken: loginResponse.refreshToken);
        await authService.logout(mockServiceCall, logoutRequest);

        final refreshRequest = RefreshTokenRequest(refreshToken: loginResponse.refreshToken);

        expect(
                () => authService.refreshToken(mockServiceCall, refreshRequest),
            throwsA(isA<GrpcError>()
                .having((e) => e.code, 'code', StatusCode.unauthenticated)
                .having((e) => e.message, 'message', 'Refresh token has been invalidated.'))
        );
    });
  });
}
