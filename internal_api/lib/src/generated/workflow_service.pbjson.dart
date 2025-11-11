// This is a generated file - do not edit.
//
// Generated from workflow_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use workflowRequestDescriptor instead')
const WorkflowRequest$json = {
  '1': 'WorkflowRequest',
  '2': [
    {'1': 'workflow_id', '3': 1, '4': 1, '5': 9, '10': 'workflowId'},
    {'1': 'payload', '3': 2, '4': 1, '5': 9, '10': 'payload'},
  ],
};

/// Descriptor for `WorkflowRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workflowRequestDescriptor = $convert.base64Decode(
    'Cg9Xb3JrZmxvd1JlcXVlc3QSHwoLd29ya2Zsb3dfaWQYASABKAlSCndvcmtmbG93SWQSGAoHcG'
    'F5bG9hZBgCIAEoCVIHcGF5bG9hZA==');

@$core.Deprecated('Use workflowResponseDescriptor instead')
const WorkflowResponse$json = {
  '1': 'WorkflowResponse',
  '2': [
    {'1': 'success', '3': 1, '4': 1, '5': 8, '10': 'success'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `WorkflowResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List workflowResponseDescriptor = $convert.base64Decode(
    'ChBXb3JrZmxvd1Jlc3BvbnNlEhgKB3N1Y2Nlc3MYASABKAhSB3N1Y2Nlc3MSGAoHbWVzc2FnZR'
    'gCIAEoCVIHbWVzc2FnZQ==');
