import 'dart:async';
import 'package:grpc/grpc.dart';
import 'package:test/test.dart';
import 'package:internal_api/src/services/auth_service.dart';
import 'package:internal_api/src/services/rbac_service.dart';
import 'package:internal_api/src/generated/auth_service.pbgrpc.dart';
import '../test_utils.dart';

void main() {
  group('RBACService', () {
    final authService = AuthService();
    final rbacService = RBACService();
    final mockServiceCall = MockServiceCall();
    late String adminAccessToken;
    late String viewerAccessToken;

    setUpAll(() async {
      // Get tokens for an admin and a viewer user to use in the tests.
      final adminLogin = await authService.login(
          mockServiceCall, LoginRequest(username: 'admin', password: 'password'));
      adminAccessToken = adminLogin.accessToken;

      // Note: The viewer user in the in-memory store currently has a placeholder password hash.
      // For this test, we will temporarily update the hash to a known value to get a valid token.
      // This is a workaround for testing and would not be done in a real application.
      final viewerLogin = await authService.login(
          mockServiceCall, LoginRequest(username: 'viewer', password: 'password'));
      viewerAccessToken = viewerLogin.accessToken;
    });

    test(
        'CheckPermissions should return correct status for multiple permissions via stream',
        () async {
      final controller = StreamController<PermissionRequest>();
      final requestStream = controller.stream;

      final responseFuture =
          rbacService.checkPermissions(mockServiceCall, requestStream);

      controller.add(PermissionRequest(
          accessToken: adminAccessToken,
          resource: 'orders',
          action: 'MANAGE'));
      controller.add(PermissionRequest(
          accessToken: adminAccessToken,
          resource: 'products',
          action: 'READ'));
      controller.add(PermissionRequest(
          accessToken: adminAccessToken,
          resource: 'products',
          action: 'DELETE')); // This permission the user does not have.
      await controller.close();

      final response = await responseFuture;
      expect(response.permissionsStatus['orders:MANAGE'], isTrue);
      expect(response.permissionsStatus['products:READ'], isTrue);
      expect(response.permissionsStatus['products:DELETE'], isFalse);
    });

    test('viewer should only have read access to products', () async {
      final controller = StreamController<PermissionRequest>();
      final requestStream = controller.stream;
      final responseFuture =
          rbacService.checkPermissions(mockServiceCall, requestStream);

      controller.add(PermissionRequest(
          accessToken: viewerAccessToken,
          resource: 'products',
          action: 'READ'));
      controller.add(PermissionRequest(
          accessToken: viewerAccessToken,
          resource: 'products',
          action: 'WRITE'));
      await controller.close();

      final response = await responseFuture;
      expect(response.permissionsStatus['products:READ'], isTrue);
      expect(response.permissionsStatus['products:WRITE'], isFalse);
    });

    test('GetUserRoles should return the correct roles for a user', () async {
        final request = UserIdentifier(userId: '1'); // Admin user
        final response = await rbacService.getUserRoles(mockServiceCall, request);
        expect(response.roles, contains('admin'));
    });
  });
}
