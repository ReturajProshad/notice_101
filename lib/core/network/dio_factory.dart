import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Builds a [Dio] with shared defaults. Pass an [adapter] to swap the
/// transport; moving to a real backend only changes this call.
Dio createDio({required String baseUrl, HttpClientAdapter? adapter}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );
  if (adapter != null) dio.httpClientAdapter = adapter;
  if (kDebugMode) {
    dio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true, logPrint: _log),
    );
  }
  return dio;
}

void _log(Object? message) => debugPrint(message?.toString());
