import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:notice_101/core/debug/mock_api_settings.dart';
import 'package:notice_101/core/network/connectivity_probe.dart';

/// A response produced by a fake endpoint.
class MockResponse {
  const MockResponse(this.statusCode, [this.data]);

  final int statusCode;
  final Object? data;
}

/// Answers one request. Features plug their fake routes in through this.
typedef MockRequestHandler = Future<MockResponse> Function(RequestOptions);

/// Dio adapter that acts like a slow server: delay, connectivity check,
/// fail-once switches, then [handler]. Dio's full pipeline still runs.
class MockHttpAdapter implements HttpClientAdapter {
  MockHttpAdapter({
    required this.handler,
    required this.settings,
    this.probe = const ConnectivityProbe(),
  });

  final MockRequestHandler handler;
  final MockApiSettings settings;
  final ConnectivityProbe probe;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isRead = options.method.toUpperCase() == 'GET';
    await Future<void>.delayed(
      isRead ? settings.readLatency : settings.writeLatency,
    );

    if (!await probe.isOnline()) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'Device is offline',
      );
    }

    final forcedFailure = isRead
        ? settings.consumeLoadFailure()
        : settings.consumeSaveFailure();
    final response = forcedFailure
        ? const MockResponse(503, {'message': 'Service unavailable (debug)'})
        : await handler(options);

    return ResponseBody.fromString(
      jsonEncode(response.data),
      response.statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
