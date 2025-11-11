import 'dart:async';

import 'package:grpc/grpc.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';

import '../generated/auth_service.pbgrpc.dart';
import '../data/in_memory_store.dart' as db;
import '../models/permission.dart';

const _jwtSecret = 'your-super-secret-key-that-is-at-least-32-chars-long';

class RBACService extends RBACServiceBase {
  @override
  Future<CheckPermissionsResponse> checkPermissions(
      ServiceCall call, Stream<PermissionRequest> requestStream) async {
    final response = CheckPermissionsResponse();
    final permissionsToCheck = <Permission>[];
    String? accessToken;

    await for (var request in requestStream) {
      accessToken ??= request.accessToken;
      permissionsToCheck.add(Permission(
        resource: request.resource,
        action: request.action,
      ));
    }

    if (accessToken == null) {
      throw GrpcError.invalidArgument('Access token is required.');
    }

    try {
      final jwt = JWT.verify(accessToken, SecretKey(_jwtSecret));
      final List<String> roleIds = List<String>.from(jwt.payload['roles']);

      final userPermissions = roleIds
          .map((roleId) => db.getRoleById(roleId))
          .where((role) => role != null)
          .expand((role) => role!.permissions)
          .toSet();

      for (var p in permissionsToCheck) {
        final key = '${p.resource}:${p.action}';
        response.permissionsStatus[key] = userPermissions.contains(p);
      }

      return response;

    } on JWTExpiredException {
      throw GrpcError.unauthenticated('Access token expired.');
    } on JWTException catch (e) {
      throw GrpcError.unauthenticated('Invalid access token: ${e.message}');
    } catch (e) {
      throw GrpcError.internal('An unexpected error occurred during permission check.');
    }
  }

  @override
  Future<UserRolesResponse> getUserRoles(
      ServiceCall call, UserIdentifier request) async {
    final user = db.users.firstWhere(
      (user) => user.id == request.userId,
      orElse: () => throw GrpcError.notFound('User not found.'),
    );

    final roleNames = user.roleIds
        .map((roleId) => db.getRoleById(roleId))
        .where((role) => role != null)
        .map((role) => role!.name)
        .toList();

    return UserRolesResponse(roles: roleNames);
  }
}
