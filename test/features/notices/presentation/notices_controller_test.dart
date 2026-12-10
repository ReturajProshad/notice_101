import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/di/notices_providers.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_view_providers.dart';

import '../../../helpers/pump_app.dart';

void main() {
  late FakeNoticeRepository repository;
  late ProviderContainer container;

  NoticesController controller() =>
      container.read(noticesControllerProvider.notifier);

  bool isRead(String id) => container
      .read(noticesControllerProvider)
      .requireValue
      .notices
      .firstWhere((n) => n.id == id)
      .isRead;

  setUp(() async {
    repository = FakeNoticeRepository();
    container = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
    );
    container.listen(noticesControllerProvider, (_, _) {});
    container.listen(visibleNoticesProvider, (_, _) {});

    repository.lastLoad.complete(
      testFeed([
        testNotice(id: 'a'),
        testNotice(id: 'b'),
        testNotice(id: 'c', isRead: true, category: NoticeCategory.general),
      ]),
    );
    await container.read(noticesControllerProvider.future);
  });

  group('markAsRead', () {
    test('marks read before the save finishes', () async {
      repository.saveGate = Completer<void>();
      final save = controller().markAsRead('a');

      expect(isRead('a'), isTrue);
      expect(container.read(unreadCountProvider), 1);

      repository.saveGate!.complete();
      expect(await save, isTrue);
      expect(isRead('a'), isTrue);
    });

    test('a double tap sends only one save', () async {
      repository.saveGate = Completer<void>();
      final first = controller().markAsRead('a');
      final second = controller().markAsRead('a');
      repository.saveGate!.complete();
      await Future.wait([first, second]);

      expect(repository.markReadCalls, ['a']);
    });

    test('a failed save rolls back to unread', () async {
      repository.failSaves = true;

      expect(await controller().markAsRead('a'), isFalse);
      expect(isRead('a'), isFalse);
      expect(container.read(unreadCountProvider), 2);
    });

    test('rolling back one notice leaves another read', () async {
      final gateA = Completer<void>();
      repository
        ..saveGate = gateA
        ..failSaves = true;
      final failingA = controller().markAsRead('a');

      repository
        ..saveGate = null
        ..failSaves = false;
      expect(await controller().markAsRead('b'), isTrue);

      repository.failSaves = true;
      gateA.complete();
      expect(await failingA, isFalse);

      expect(isRead('a'), isFalse);
      expect(isRead('b'), isTrue);
    });
  });

  group('markAsUnread', () {
    test('marks unread at once and saves through the unread call', () async {
      expect(await controller().markAsUnread('c'), isTrue);
      expect(isRead('c'), isFalse);
      expect(container.read(unreadCountProvider), 3);
      expect(repository.markUnreadCalls, ['c']);
      expect(repository.markReadCalls, isEmpty);
    });

    test('a failed save rolls back to read', () async {
      repository.failSaves = true;

      expect(await controller().markAsUnread('c'), isFalse);
      expect(isRead('c'), isTrue);
    });

    test('does nothing for a notice that is already unread', () async {
      expect(await controller().markAsUnread('a'), isTrue);
      expect(repository.markUnreadCalls, isEmpty);
    });
  });

  group('markAllAsRead', () {
    test('marks everything read at once', () async {
      expect(await controller().markAllAsRead(), isTrue);
      expect(container.read(unreadCountProvider), 0);
    });

    test('a failure restores only the notices that were unread', () async {
      repository.failSaves = true;

      expect(await controller().markAllAsRead(), isFalse);
      expect(isRead('a'), isFalse);
      expect(isRead('b'), isFalse);
      expect(isRead('c'), isTrue);
    });

    test('a double tap sends only one save', () async {
      repository.saveGate = Completer<void>();
      final first = controller().markAllAsRead();
      final second = controller().markAllAsRead();
      repository.saveGate!.complete();
      await Future.wait([first, second]);

      expect(repository.markAllCalls, 1);
    });
  });

  group('visibleNotices', () {
    test('Unread hides read notices but keeps the opened one', () async {
      container
          .read(selectedFilterProvider.notifier)
          .select(NoticeFilter.unread);
      expect(container.read(visibleNoticesProvider).map((n) => n.id), [
        'a',
        'b',
      ]);

      container.read(expandedNoticeProvider.notifier).toggle('a');
      await controller().markAsRead('a');
      expect(container.read(visibleNoticesProvider).map((n) => n.id), [
        'a',
        'b',
      ]);

      container.read(expandedNoticeProvider.notifier).close();
      expect(container.read(visibleNoticesProvider).map((n) => n.id), ['b']);
    });

    test('a category narrows either filter; tapping it again clears', () {
      final category = container.read(selectedCategoryProvider.notifier)
        ..toggle(NoticeCategory.general);
      expect(container.read(visibleNoticesProvider).map((n) => n.id), ['c']);

      container
          .read(selectedFilterProvider.notifier)
          .select(NoticeFilter.unread);
      expect(container.read(visibleNoticesProvider), isEmpty);

      category.toggle(NoticeCategory.general);
      expect(container.read(visibleNoticesProvider).map((n) => n.id), [
        'a',
        'b',
      ]);
    });
  });
}
