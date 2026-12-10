import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/data/mock/notices_mock_api.dart';

void main() {
  final now = DateTime.utc(2026, 12, 20, 12);
  late NoticesMockApi api;

  setUp(() {
    api = NoticesMockApi(
      loadJson: () => File(NoticesMockApi.assetPath).readAsString(),
      clock: () => now,
    );
  });

  Future<Map<String, dynamic>> send(
    String method,
    String path, [
    Map<String, dynamic>? query,
  ]) async {
    final response = await api.handle(
      RequestOptions(method: method, path: path, queryParameters: query),
    );
    return response.data! as Map<String, dynamic>;
  }

  List<Map<String, dynamic>> noticesOf(Map<String, dynamic> body) =>
      (body['notices'] as List<dynamic>).cast<Map<String, dynamic>>();

  test('GET /notices returns all 12 notices, newest first', () async {
    final body = await send('GET', '/notices');
    final notices = noticesOf(body);

    expect(notices, hasLength(12));
    expect(body['server_time'], now.toIso8601String());
    final times = notices.map((n) => n['published_at'] as String).toList();
    expect(times, [...times]..sort((a, b) => b.compareTo(a)));
  });

  test('timestamps are shifted so the newest notice is recent', () async {
    final newest = noticesOf(await send('GET', '/notices')).first;
    final age = now.difference(
      DateTime.parse(newest['published_at'] as String),
    );
    expect(age, const Duration(minutes: 30));
  });

  test('filter=unread returns only unread notices', () async {
    final notices = noticesOf(
      await send('GET', '/notices', {'filter': 'unread'}),
    );
    expect(notices, isNotEmpty);
    expect(notices.every((n) => n['is_read'] == false), isTrue);
  });

  test('POST /notices/{id}/read is reflected by the next GET', () async {
    expect(await send('POST', '/notices/n_001/read'), {
      'id': 'n_001',
      'is_read': true,
    });
    final unread = noticesOf(
      await send('GET', '/notices', {'filter': 'unread'}),
    );
    expect(unread.map((n) => n['id']), isNot(contains('n_001')));
  });

  test('DELETE /notices/{id}/read marks it unread again', () async {
    expect(await send('DELETE', '/notices/n_002/read'), {
      'id': 'n_002',
      'is_read': false,
    });
    final unread = noticesOf(
      await send('GET', '/notices', {'filter': 'unread'}),
    );
    expect(unread.map((n) => n['id']), contains('n_002'));
  });

  test('POST /notices/read-all reports the count and clears unread', () async {
    final unreadBefore = noticesOf(
      await send('GET', '/notices', {'filter': 'unread'}),
    ).length;

    expect(await send('POST', '/notices/read-all'), {'updated': unreadBefore});
    expect(
      noticesOf(await send('GET', '/notices', {'filter': 'unread'})),
      isEmpty,
    );
  });

  test('unknown notice id answers 404', () async {
    final response = await api.handle(
      RequestOptions(method: 'POST', path: '/notices/nope/read'),
    );
    expect(response.statusCode, 404);
  });
}
