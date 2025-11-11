// This is a generated file - do not edit.
//
// Generated from auth_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'auth_service.pb.dart' as $0;

export 'auth_service.pb.dart';

/// Service for user authentication.
@$pb.GrpcServiceName('internal_api.AuthService')
class AuthServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  AuthServiceClient(super.channel, {super.options, super.interceptors});

  /// Handles user login and returns JWT tokens.
  $grpc.ResponseFuture<$0.LoginResponse> login(
    $0.LoginRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$login, request, options: options);
  }

  /// Refreshes an access token using a refresh token.
  $grpc.ResponseFuture<$0.RefreshTokenResponse> refreshToken(
    $0.RefreshTokenRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$refreshToken, request, options: options);
  }

  /// Logs a user out by invalidating their refresh token.
  $grpc.ResponseFuture<$0.LogoutResponse> logout(
    $0.LogoutRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$logout, request, options: options);
  }

  // method descriptors

  static final _$login = $grpc.ClientMethod<$0.LoginRequest, $0.LoginResponse>(
      '/internal_api.AuthService/Login',
      ($0.LoginRequest value) => value.writeToBuffer(),
      $0.LoginResponse.fromBuffer);
  static final _$refreshToken =
      $grpc.ClientMethod<$0.RefreshTokenRequest, $0.RefreshTokenResponse>(
          '/internal_api.AuthService/RefreshToken',
          ($0.RefreshTokenRequest value) => value.writeToBuffer(),
          $0.RefreshTokenResponse.fromBuffer);
  static final _$logout =
      $grpc.ClientMethod<$0.LogoutRequest, $0.LogoutResponse>(
          '/internal_api.AuthService/Logout',
          ($0.LogoutRequest value) => value.writeToBuffer(),
          $0.LogoutResponse.fromBuffer);
}

@$pb.GrpcServiceName('internal_api.AuthService')
abstract class AuthServiceBase extends $grpc.Service {
  $core.String get $name => 'internal_api.AuthService';

  AuthServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.LoginRequest, $0.LoginResponse>(
        'Login',
        login_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.LoginRequest.fromBuffer(value),
        ($0.LoginResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.RefreshTokenRequest, $0.RefreshTokenResponse>(
            'RefreshToken',
            refreshToken_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.RefreshTokenRequest.fromBuffer(value),
            ($0.RefreshTokenResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.LogoutRequest, $0.LogoutResponse>(
        'Logout',
        logout_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.LogoutRequest.fromBuffer(value),
        ($0.LogoutResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.LoginResponse> login_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.LoginRequest> $request) async {
    return login($call, await $request);
  }

  $async.Future<$0.LoginResponse> login(
      $grpc.ServiceCall call, $0.LoginRequest request);

  $async.Future<$0.RefreshTokenResponse> refreshToken_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RefreshTokenRequest> $request) async {
    return refreshToken($call, await $request);
  }

  $async.Future<$0.RefreshTokenResponse> refreshToken(
      $grpc.ServiceCall call, $0.RefreshTokenRequest request);

  $async.Future<$0.LogoutResponse> logout_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.LogoutRequest> $request) async {
    return logout($call, await $request);
  }

  $async.Future<$0.LogoutResponse> logout(
      $grpc.ServiceCall call, $0.LogoutRequest request);
}

/// Service for Role-Based Access Control.
@$pb.GrpcServiceName('internal_api.RBACService')
class RBACServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  RBACServiceClient(super.channel, {super.options, super.interceptors});

  /// Checks if a user has a set of permissions.
  /// This uses client-side streaming to allow checking multiple permissions at once.
  $grpc.ResponseFuture<$0.CheckPermissionsResponse> checkPermissions(
    $async.Stream<$0.PermissionRequest> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$checkPermissions, request, options: options)
        .single;
  }

  /// Retrieves the roles assigned to a user.
  $grpc.ResponseFuture<$0.UserRolesResponse> getUserRoles(
    $0.UserIdentifier request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getUserRoles, request, options: options);
  }

  // method descriptors

  static final _$checkPermissions =
      $grpc.ClientMethod<$0.PermissionRequest, $0.CheckPermissionsResponse>(
          '/internal_api.RBACService/CheckPermissions',
          ($0.PermissionRequest value) => value.writeToBuffer(),
          $0.CheckPermissionsResponse.fromBuffer);
  static final _$getUserRoles =
      $grpc.ClientMethod<$0.UserIdentifier, $0.UserRolesResponse>(
          '/internal_api.RBACService/GetUserRoles',
          ($0.UserIdentifier value) => value.writeToBuffer(),
          $0.UserRolesResponse.fromBuffer);
}

@$pb.GrpcServiceName('internal_api.RBACService')
abstract class RBACServiceBase extends $grpc.Service {
  $core.String get $name => 'internal_api.RBACService';

  RBACServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.PermissionRequest, $0.CheckPermissionsResponse>(
            'CheckPermissions',
            checkPermissions,
            true,
            false,
            ($core.List<$core.int> value) =>
                $0.PermissionRequest.fromBuffer(value),
            ($0.CheckPermissionsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UserIdentifier, $0.UserRolesResponse>(
        'GetUserRoles',
        getUserRoles_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UserIdentifier.fromBuffer(value),
        ($0.UserRolesResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.CheckPermissionsResponse> checkPermissions(
      $grpc.ServiceCall call, $async.Stream<$0.PermissionRequest> request);

  $async.Future<$0.UserRolesResponse> getUserRoles_Pre($grpc.ServiceCall $call,
      $async.Future<$0.UserIdentifier> $request) async {
    return getUserRoles($call, await $request);
  }

  $async.Future<$0.UserRolesResponse> getUserRoles(
      $grpc.ServiceCall call, $0.UserIdentifier request);
}
