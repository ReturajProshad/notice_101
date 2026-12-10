import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/debug/mock_api_settings.dart';
import 'package:notice_101/core/network/connectivity_probe.dart';
import 'package:notice_101/core/network/mock_http_adapter.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:notice_101/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_101/features/notices/data/mock/notices_mock_api.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';

class _FakeProbe implements ConnectivityProbe {
  bool online = true;

  @override
  String get host => 'test';

  @override
  Duration get timeout => Duration.zero;

  @override
  Future<bool> isOnline() async => online;
}

class _FakeLocal implements NoticeLocalDataSource {
  final Map<String, bool> states = {};

  Set<String> get ids => {
    for (final MapEntry(:key, :value) in states.entries)
      if (value) key,
  };

  @override
  Future<Map<String, bool>> readStates() async => {...states};

  @override
  Future<void> saveReadState(Iterable<String> ids, {required bool read}) async {
    for (final id in ids) {
      states[id] = read;
    }
  }
}

void main() {
  late _FakeProbe probe;
  late _FakeLocal local;
  late MockApiSettings settings;
  late NoticeRepositoryImpl repository;

  NoticeRepositoryImpl buildRepository() {
    final dio = Dio(BaseOptions(baseUrl: 'https://test.mock'))
      ..httpClientAdapter = MockHttpAdapter(
        handler: NoticesMockApi(
          loadJson: () => File(NoticesMockApi.assetPath).readAsString(),
        ).handle,
        settings: settings,
        probe: probe,
      );
    return NoticeRepositoryImpl(
      remote: NoticeRemoteDataSource(dio),
      local: local,
    );
  }

  setUp(() {
    probe = _FakeProbe();
    local = _FakeLocal();
    settings = MockApiSettings(
      readLatency: Duration.zero,
      writeLatency: Duration.zero,
    );
    repository = buildRepository();
  });

  test('maps the API response to domain notices', () async {
    final feed = await repository.getNotices();
    final first = feed.notices.first;

    expect(feed.notices, hasLength(12));
    expect(first.id, 'n_001');
    expect(first.title.resolve('en'), 'Class rescheduled');
    expect(first.title.resolve('bn'), 'ক্লাসের সময় পরিবর্তন');
  });

  test('markAsRead saves on the device and survives a fresh server', () async {
    await repository.markAsRead('n_001');
    expect(local.ids, contains('n_001'));

    // A new repository means a new mock server: like an app restart.
    repository = buildRepository();
    final feed = await repository.getNotices();
    final n001 = feed.notices.firstWhere((n) => n.id == 'n_001');
    expect(n001.isRead, isTrue);

    final unread = await repository.getNotices(filter: NoticeFilter.unread);
    expect(unread.notices.map((n) => n.id), isNot(contains('n_001')));
  });

  test('markAsUnread beats a server read and survives a restart', () async {
    final before = await repository.getNotices();
    expect(before.notices.firstWhere((n) => n.id == 'n_002').isRead, isTrue);

    await repository.markAsUnread('n_002');
    expect(local.states['n_002'], isFalse);

    repository = buildRepository();
    final after = await repository.getNotices();
    expect(after.notices.firstWhere((n) => n.id == 'n_002').isRead, isFalse);
  });

  test('markAllAsRead returns the count and saves every id', () async {
    final feed = await repository.getNotices();
    final unreadCount = feed.notices.where((n) => !n.isRead).length;

    expect(await repository.markAllAsRead(), unreadCount);
    expect(local.ids, feed.notices.map((n) => n.id).toSet());
  });

  test('offline load throws NoticeNetworkFailure', () async {
    probe.online = false;
    await expectLater(
      repository.getNotices(),
      throwsA(isA<NoticeNetworkFailure>()),
    );
  });

  test('armed load failure fails once, then recovers', () async {
    settings.failNextLoad();
    await expectLater(
      repository.getNotices(),
      throwsA(isA<NoticeServerFailure>()),
    );
    expect((await repository.getNotices()).notices, hasLength(12));
  });

  test('armed save failure throws and keeps nothing on device', () async {
    settings.failNextSave();
    await expectLater(
      repository.markAsRead('n_001'),
      throwsA(isA<NoticeServerFailure>()),
    );
    expect(local.ids, isEmpty);

    await repository.markAsRead('n_001');
    expect(local.ids, contains('n_001'));
  });
}
