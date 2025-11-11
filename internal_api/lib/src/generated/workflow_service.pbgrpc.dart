// This is a generated file - do not edit.
//
// Generated from workflow_service.proto.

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

import 'workflow_service.pb.dart' as $0;

export 'workflow_service.pb.dart';

/// The workflow service definition.
@$pb.GrpcServiceName('internal_api.WorkflowService')
class WorkflowServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  WorkflowServiceClient(super.channel, {super.options, super.interceptors});

  /// Executes a workflow.
  $grpc.ResponseFuture<$0.WorkflowResponse> execute(
    $0.WorkflowRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$execute, request, options: options);
  }

  // method descriptors

  static final _$execute =
      $grpc.ClientMethod<$0.WorkflowRequest, $0.WorkflowResponse>(
          '/internal_api.WorkflowService/Execute',
          ($0.WorkflowRequest value) => value.writeToBuffer(),
          $0.WorkflowResponse.fromBuffer);
}

@$pb.GrpcServiceName('internal_api.WorkflowService')
abstract class WorkflowServiceBase extends $grpc.Service {
  $core.String get $name => 'internal_api.WorkflowService';

  WorkflowServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.WorkflowRequest, $0.WorkflowResponse>(
        'Execute',
        execute_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.WorkflowRequest.fromBuffer(value),
        ($0.WorkflowResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.WorkflowResponse> execute_Pre($grpc.ServiceCall $call,
      $async.Future<$0.WorkflowRequest> $request) async {
    return execute($call, await $request);
  }

  $async.Future<$0.WorkflowResponse> execute(
      $grpc.ServiceCall call, $0.WorkflowRequest request);
}
