import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:notice_101/core/debug/debug_providers.dart';
import 'package:notice_101/core/network/dio_factory.dart';
import 'package:notice_101/core/network/mock_http_adapter.dart';
import 'package:notice_101/core/storage/storage_providers.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:notice_101/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_101/features/notices/data/mock/notices_mock_api.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/domain/usecases/get_notices.dart';
import 'package:notice_101/features/notices/domain/usecases/mark_all_notices_as_read.dart';
import 'package:notice_101/features/notices/domain/usecases/mark_notice_as_read.dart';
import 'package:notice_101/features/notices/domain/usecases/mark_notice_as_unread.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_providers.g.dart';

// Composition root for the notices feature.
//
// This is the ONLY file outside `data/` that imports the data layer.
// Presentation reads the use-case providers below and only ever sees
// domain types, which keeps the brief's rule: screens never import data.

@Riverpod(keepAlive: true)
NoticesMockApi noticesMockApi(Ref ref) => NoticesMockApi(
  loadJson: () => rootBundle.loadString(NoticesMockApi.assetPath),
);

@Riverpod(keepAlive: true)
Dio noticesDio(Ref ref) {
  final dio = createDio(
    baseUrl: 'https://api.notice101.mock',
    adapter: MockHttpAdapter(
      handler: ref.watch(noticesMockApiProvider).handle,
      settings: ref.watch(mockApiSettingsProvider),
    ),
  );
  ref.onDispose(dio.close);
  return dio;
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) => NoticeRepositoryImpl(
  remote: NoticeRemoteDataSource(ref.watch(noticesDioProvider)),
  local: NoticeLocalDataSource(ref.watch(sharedPreferencesProvider)),
);

@riverpod
GetNotices getNotices(Ref ref) =>
    GetNotices(ref.watch(noticeRepositoryProvider));

@riverpod
MarkNoticeAsRead markNoticeAsRead(Ref ref) =>
    MarkNoticeAsRead(ref.watch(noticeRepositoryProvider));

@riverpod
MarkNoticeAsUnread markNoticeAsUnread(Ref ref) =>
    MarkNoticeAsUnread(ref.watch(noticeRepositoryProvider));

@riverpod
MarkAllNoticesAsRead markAllNoticesAsRead(Ref ref) =>
    MarkAllNoticesAsRead(ref.watch(noticeRepositoryProvider));
