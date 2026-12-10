import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/app/app.dart';
import 'package:notice_101/core/l10n/app_locales.dart';
import 'package:notice_101/features/notices/di/notices_providers.dart';
import 'package:notice_101/features/notices/domain/entities/localized_text.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Repository whose every load waits until the test completes it.
class FakeNoticeRepository implements NoticeRepository {
  final List<Completer<NoticeFeed>> loads = [];

  Completer<NoticeFeed> get lastLoad => loads.last;

  @override
  Future<NoticeFeed> getNotices({NoticeFilter filter = NoticeFilter.all}) {
    final completer = Completer<NoticeFeed>();
    loads.add(completer);
    return completer.future;
  }

  @override
  Future<void> markAsRead(String id) async {}

  @override
  Future<int> markAllAsRead() async => 0;
}

final DateTime testNow = DateTime.utc(2026, 12, 10, 6);

Notice testNotice({
  required String id,
  String title = 'Exam routine published',
  String titleBn = 'পরীক্ষার রুটিন প্রকাশিত',
  NoticeCategory category = NoticeCategory.exams,
  Duration age = const Duration(hours: 2),
  bool isRead = false,
}) => Notice(
  id: id,
  category: category,
  title: LocalizedText(en: title, bn: titleBn),
  body: const LocalizedText(en: 'Body', bn: 'বিবরণ'),
  publishedAt: testNow.subtract(age),
  isRead: isRead,
);

NoticeFeed testFeed(List<Notice> notices) =>
    NoticeFeed(serverTime: testNow, notices: notices);

Duration? _noRetry(int retryCount, Object error) => null;

/// Boots the real app with localisation loaded and [repository] injected.
/// Uses `pump`, not `pumpAndSettle`: the skeleton shimmer never settles.
Future<void> pumpNoticeApp(
  WidgetTester tester, {
  required NoticeRepository repository,
  Locale locale = AppLocales.en,
}) async {
  SharedPreferences.setMockInitialValues({});
  EasyLocalization.logger.enableBuildModes = [];
  await EasyLocalization.ensureInitialized();

  await tester.runAsync(() async {
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: AppLocales.supported,
        path: AppLocales.path,
        fallbackLocale: AppLocales.en,
        startLocale: locale,
        saveLocale: false,
        child: ProviderScope(
          retry: _noRetry,
          overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
          child: const NoticeApp(),
        ),
      ),
    );
    // Let easy_localization finish reading the JSON asset.
    await Future<void>.delayed(const Duration(milliseconds: 100));
  });
  await tester.pump();
  await tester.pump();
}

/// Completes [completer] and lets the UI react (switch animation included).
Future<void> settleLoad(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}
