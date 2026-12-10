import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/app_locales.dart';
import 'package:notice_101/core/widgets/responsive.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_list.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_skeleton.dart';

import '../../../helpers/pump_app.dart';

void main() {
  late FakeNoticeRepository repository;

  setUp(() => repository = FakeNoticeRepository());

  final feed = testFeed([
    testNotice(id: 'n1'),
    testNotice(
      id: 'n2',
      title: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      category: NoticeCategory.general,
      age: const Duration(days: 3),
      isRead: true,
    ),
  ]);

  testWidgets('shows skeletons while the first load is in flight', (
    tester,
  ) async {
    await pumpNoticeApp(tester, repository: repository);

    expect(find.byType(NoticesSkeleton), findsOneWidget);
    expect(find.byType(NoticeCard), findsNothing);
  });

  testWidgets('shows notices; only unread ones carry "New"', (tester) async {
    await pumpNoticeApp(tester, repository: repository);
    repository.lastLoad.complete(feed);
    await settleLoad(tester);

    expect(find.byType(NoticeCard), findsNWidgets(2));
    expect(find.text('Exam routine published'), findsOneWidget);
    expect(find.text('2 h ago · Exams'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
  });

  testWidgets('shows the empty state when there are no notices', (
    tester,
  ) async {
    await pumpNoticeApp(tester, repository: repository);
    repository.lastLoad.complete(testFeed([]));
    await settleLoad(tester);

    expect(find.text('No notices yet'), findsOneWidget);
    expect(
      find.text('New notices from your school show up here'),
      findsOneWidget,
    );
  });

  testWidgets('offline shows a friendly error and Retry reloads', (
    tester,
  ) async {
    await pumpNoticeApp(tester, repository: repository);
    repository.lastLoad.completeError(const NoticeNetworkFailure());
    await settleLoad(tester);

    expect(find.text("Couldn't load notices"), findsOneWidget);
    expect(find.text('Check your connection and try again.'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await settleLoad(tester);
    expect(find.byType(NoticesSkeleton), findsOneWidget);
    expect(repository.loads, hasLength(2));

    repository.lastLoad.complete(feed);
    await settleLoad(tester);
    expect(find.byType(NoticeCard), findsNWidgets(2));
  });

  testWidgets('server error shows the generic message', (tester) async {
    await pumpNoticeApp(tester, repository: repository);
    repository.lastLoad.completeError(const NoticeServerFailure(503));
    await settleLoad(tester);

    expect(
      find.text('Something went wrong on our side. Please try again.'),
      findsOneWidget,
    );
  });

  testWidgets('failed pull-to-refresh keeps the list and shows a snackbar', (
    tester,
  ) async {
    await pumpNoticeApp(tester, repository: repository);
    repository.lastLoad.complete(feed);
    await settleLoad(tester);

    await tester.fling(find.byType(NoticesList), const Offset(0, 400), 1000);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(repository.loads, hasLength(2));

    repository.lastLoad.completeError(const NoticeNetworkFailure());
    await settleLoad(tester);

    expect(find.byType(NoticeCard), findsNWidgets(2));
    expect(find.text("Couldn't refresh notices"), findsOneWidget);

    await tester.tap(find.widgetWithText(SnackBarAction, 'Retry'));
    await tester.pump();
    expect(repository.loads, hasLength(3));
    repository.lastLoad.complete(feed);
    await settleLoad(tester);
    expect(find.byType(NoticeCard), findsNWidgets(2));
  });

  testWidgets('Bangla shows Bangla titles and Bangla digits', (tester) async {
    await pumpNoticeApp(tester, repository: repository, locale: AppLocales.bn);
    repository.lastLoad.complete(feed);
    await settleLoad(tester);

    expect(find.text('পরীক্ষার রুটিন প্রকাশিত'), findsOneWidget);
    expect(find.text('২ ঘণ্টা আগে · পরীক্ষা'), findsOneWidget);
    expect(find.text('নতুন'), findsOneWidget);
  });

  testWidgets('cards stay readable on a tablet', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpNoticeApp(tester, repository: repository);
    repository.lastLoad.complete(feed);
    await settleLoad(tester);

    final width = tester.getSize(find.byType(NoticeCard).first).width;
    expect(width, lessThanOrEqualTo(Responsive.maxContentWidth));
  });
}
