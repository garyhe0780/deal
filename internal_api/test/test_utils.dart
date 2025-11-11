import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:grpc/service_api.dart';

/// A mock implementation of [ServiceCall] for testing gRPC services.
class MockServiceCall extends ServiceCall {
  final Map<String, String> _clientMetadata;
  final Map<String, String> _sentHeaders = {};
  final Map<String, String> _sentTrailers = {};

  MockServiceCall([Map<String, String>? clientMetadata])
      : _clientMetadata = clientMetadata ?? {},
        super();

  @override
  Map<String, String> get clientMetadata => _clientMetadata;

  @override
  bool get isCanceled => false;

  @override
  Future<void> get onCancel => Completer<void>().future;

  @override
  String get peer => 'test-peer';

  @override
  String? get protocol => 'http/2';

  @override
  void sendTrailers({int? status, String? message}) {
    // No-op for testing.
  }

  @override
  Future<void> terminate() async {
    // No-op for testing.
  }

  // Adding missing implementations below

  @override
  X509Certificate? get clientCertificate => null;

  @override
  DateTime? get deadline => null;

  @override
  Map<String, String>? get headers => _clientMetadata;

  @override
  bool get isTimedOut => false;

  @override
  InternetAddress? get remoteAddress => null;

  @override
  void sendHeaders() {
    // No-op
  }

  @override
  Map<String, String>? get trailers => _sentTrailers;
}
