import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';

import '../../../helpers/pump_app.dart';

void main() {
  late FakeNoticeRepository repository;

  final feed = testFeed([
    testNotice(id: 'n1'),
    testNotice(
      id: 'n2',
      title: 'New live class added',
      category: NoticeCategory.classes,
      age: const Duration(hours: 20),
    ),
    testNotice(
      id: 'n3',
      title: 'Holiday notice',
      category: NoticeCategory.general,
      age: const Duration(days: 3),
      isRead: true,
      attachmentUrl: 'https://example.com/files/holiday-list.pdf',
    ),
  ]);

  Future<void> pumpLoaded(WidgetTester tester) async {
    repository = FakeNoticeRepository();
    await pumpNoticeApp(tester, repository: repository);
    repository.lastLoad.complete(feed);
    await settleLoad(tester);
  }

  Finder unreadPill(String count) => find.descendant(
    of: find.widgetWithText(ChoiceChip, 'Unread'),
    matching: find.text(count),
  );

  testWidgets('shows All / Unread chips with the unread count', (tester) async {
    await pumpLoaded(tester);

    expect(find.widgetWithText(ChoiceChip, 'All'), findsOneWidget);
    expect(unreadPill('2'), findsOneWidget);
    expect(find.text('New'), findsNWidgets(2));
  });

  testWidgets('tapping opens in place, marks read, counts down at once', (
    tester,
  ) async {
    await pumpLoaded(tester);

    await tester.tap(find.text('Exam routine published'));
    await tester.pump();

    expect(find.text('Body'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
    expect(unreadPill('1'), findsOneWidget);
    expect(repository.markReadCalls, ['n1']);

    await tester.pumpAndSettle();
    await tester.tap(find.text('Exam routine published'));
    await tester.pumpAndSettle();
    expect(find.text('Body'), findsNothing);
    expect(repository.markReadCalls, ['n1']);
  });

  testWidgets('a failed save rolls back kindly and Retry works', (
    tester,
  ) async {
    await pumpLoaded(tester);
    repository.failSaves = true;

    await tester.tap(find.text('Exam routine published'));
    await tester.pumpAndSettle();

    expect(find.text('New'), findsNWidgets(2));
    expect(unreadPill('2'), findsOneWidget);
    expect(find.text("Couldn't mark as read"), findsOneWidget);
    expect(find.textContaining('503'), findsNothing);

    repository.failSaves = false;
    await tester.tap(find.widgetWithText(SnackBarAction, 'Retry'));
    await tester.pumpAndSettle();

    expect(find.text('New'), findsOneWidget);
    expect(repository.markReadCalls, ['n1', 'n1']);
  });

  testWidgets('Mark all read clears the badge and disables itself', (
    tester,
  ) async {
    await pumpLoaded(tester);

    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();

    expect(find.text('New'), findsNothing);
    expect(unreadPill('2'), findsNothing);
    final button = tester.widget<TextButton>(
      find.widgetWithText(TextButton, 'Mark all read'),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('a failed Mark all read rolls back with Retry', (tester) async {
    await pumpLoaded(tester);
    repository.failSaves = true;

    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();

    expect(find.text('New'), findsNWidgets(2));
    expect(find.text("Couldn't mark all as read"), findsOneWidget);
  });

  testWidgets('Unread filter keeps the opened notice, then is caught up', (
    tester,
  ) async {
    await pumpLoaded(tester);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Unread'));
    await tester.pumpAndSettle();
    expect(find.byType(NoticeCard), findsNWidgets(2));
    expect(find.text('Holiday notice'), findsNothing);

    await tester.tap(find.text('Exam routine published'));
    await tester.pumpAndSettle();
    expect(find.text('Exam routine published'), findsOneWidget);

    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();
    // The opened notice stays until closed; closing it shows caught up.
    await tester.tap(find.text('Exam routine published'));
    await tester.pumpAndSettle();
    expect(find.text("You're all caught up"), findsOneWidget);
  });

  testWidgets('debug menu arms a one-off save failure', (tester) async {
    await pumpLoaded(tester);

    await tester.tap(find.byTooltip('Debug options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fail the next save'));
    await tester.pumpAndSettle();

    expect(find.text('The next save will fail once'), findsOneWidget);
  });

  testWidgets('swiping marks read, and Undo puts it back', (tester) async {
    await pumpLoaded(tester);

    await tester.drag(
      find.text('Exam routine published'),
      const Offset(500, 0),
    );
    await tester.pumpAndSettle();

    expect(unreadPill('1'), findsOneWidget);
    expect(find.text('Marked as read'), findsOneWidget);
    expect(find.text('Exam routine published'), findsOneWidget);

    await tester.tap(find.widgetWithText(SnackBarAction, 'Undo'));
    await tester.pumpAndSettle();

    expect(unreadPill('2'), findsOneWidget);
    expect(repository.markUnreadCalls, ['n1']);
  });

  testWidgets('the Undo snackbar closes by itself', (tester) async {
    await pumpLoaded(tester);

    await tester.drag(find.text('Holiday notice'), const Offset(500, 0));
    await tester.pumpAndSettle();
    expect(find.text('Marked as unread'), findsOneWidget);

    await tester.pump(const Duration(seconds: 7));
    await tester.pumpAndSettle();
    expect(find.text('Marked as unread'), findsNothing);
  });

  testWidgets('swiping a read notice marks it unread', (tester) async {
    await pumpLoaded(tester);

    await tester.drag(find.text('Holiday notice'), const Offset(-500, 0));
    await tester.pumpAndSettle();

    expect(unreadPill('3'), findsOneWidget);
    expect(find.text('Marked as unread'), findsOneWidget);
  });

  testWidgets('a failed swipe rolls back with Retry, not Undo', (tester) async {
    await pumpLoaded(tester);
    repository.failSaves = true;

    await tester.drag(find.text('Holiday notice'), const Offset(500, 0));
    await tester.pumpAndSettle();

    expect(unreadPill('2'), findsOneWidget);
    expect(find.text("Couldn't mark as unread"), findsOneWidget);
    expect(find.widgetWithText(SnackBarAction, 'Undo'), findsNothing);
  });

  testWidgets('category chips filter the list and explain an empty one', (
    tester,
  ) async {
    await pumpLoaded(tester);

    await tester.tap(find.widgetWithText(FilterChip, 'Classes'));
    await tester.pumpAndSettle();
    expect(find.byType(NoticeCard), findsOneWidget);
    expect(find.text('New live class added'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilterChip, 'Classes'));
    await tester.tap(find.widgetWithText(FilterChip, 'General'));
    await tester.tap(find.widgetWithText(ChoiceChip, 'Unread'));
    await tester.pumpAndSettle();
    expect(find.text("You're all caught up"), findsOneWidget);
  });

  testWidgets('attachment chip shows the file and copies its link', (
    tester,
  ) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map<Object?, Object?>)['text'] as String?;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await pumpLoaded(tester);

    await tester.tap(find.text('Holiday notice'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ActionChip, 'holiday-list.pdf'));
    await tester.pumpAndSettle();

    expect(copied, 'https://example.com/files/holiday-list.pdf');
    expect(find.text('Link copied'), findsOneWidget);
  });

  testWidgets('an empty category under All says nothing is here', (
    tester,
  ) async {
    repository = FakeNoticeRepository();
    await pumpNoticeApp(tester, repository: repository);
    repository.lastLoad.complete(testFeed([testNotice(id: 'only')]));
    await settleLoad(tester);

    await tester.tap(find.widgetWithText(FilterChip, 'General'));
    await tester.pumpAndSettle();

    expect(find.text('Nothing here'), findsOneWidget);
    expect(find.text("You're all caught up"), findsNothing);
  });
}
