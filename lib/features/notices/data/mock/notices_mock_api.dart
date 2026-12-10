import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:notice_101/core/network/mock_http_adapter.dart';

/// Loads the raw mock JSON. Injected so tests can read the file directly.
typedef MockJsonLoader = Future<String> Function();

/// Fake notices backend: the brief's endpoints plus mark-unread.
/// Read flags live in memory, so the next GET reflects a successful POST.
class NoticesMockApi {
  NoticesMockApi({required this._loadJson, DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  static const String assetPath = 'assets/mock/notices.json';

  final MockJsonLoader _loadJson;
  final DateTime Function() _clock;

  /// Notices by id, in the order they were loaded.
  Map<String, Map<String, Object?>>? _store;

  static final RegExp _markReadPath = RegExp(r'^/notices/([^/]+)/read$');

  Future<MockResponse> handle(RequestOptions options) async {
    final store = await _ensureLoaded();
    final method = options.method.toUpperCase();
    final path = options.uri.path;

    if (method == 'GET' && path == '/notices') {
      final unreadOnly = options.queryParameters['filter'] == 'unread';
      var notices = store.values
          .where((n) => !unreadOnly || n['is_read'] != true)
          .toList();

      // EMPTY STATE DEMO: uncomment the next line to return no notices.
      // notices = [];

      notices = [...notices]..sort(_newestFirst);
      return MockResponse(200, {
        'server_time': _clock().toUtc().toIso8601String(),
        'notices': notices,
      });
    }

    if (method == 'POST' && path == '/notices/read-all') {
      var updated = 0;
      for (final notice in store.values) {
        if (notice['is_read'] != true) {
          notice['is_read'] = true;
          updated++;
        }
      }
      return MockResponse(200, {'updated': updated});
    }

    final markRead = _markReadPath.firstMatch(path);
    final read = switch (method) {
      'POST' => true,
      'DELETE' => false,
      _ => null,
    };
    if (markRead != null && read != null) {
      final id = markRead.group(1)!;
      final notice = store[id];
      if (notice == null) {
        return const MockResponse(404, {'message': 'Notice not found'});
      }
      notice['is_read'] = read;
      return MockResponse(200, {'id': id, 'is_read': read});
    }

    return const MockResponse(404, {'message': 'Not found'});
  }

  Future<Map<String, Map<String, Object?>>> _ensureLoaded() async {
    final existing = _store;
    if (existing != null) return existing;

    final json = jsonDecode(await _loadJson()) as Map<String, Object?>;
    final seedTime = DateTime.parse(json['seed_time']! as String);
    // Shift every timestamp so the newest notice is always "just now"-ish,
    // whatever day the app is opened. The JSON stays readable and fixed.
    final shift = _clock().toUtc().difference(seedTime);

    final notices = (json['notices']! as List<Object?>)
        .cast<Map<String, Object?>>();
    return _store = {
      for (final notice in notices)
        notice['id']! as String: {
          ...notice,
          'published_at': DateTime.parse(notice['published_at']! as String)
              .add(shift)
              .toUtc()
              .toIso8601String(),
        },
    };
  }

  static int _newestFirst(Map<String, Object?> a, Map<String, Object?> b) =>
      (b['published_at']! as String).compareTo(a['published_at']! as String);
}
