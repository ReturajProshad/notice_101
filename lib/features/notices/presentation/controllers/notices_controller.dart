import 'package:notice_101/features/notices/di/notices_providers.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_controller.g.dart';

/// Owns the notices list and its read state, updated optimistically.
@riverpod
class NoticesController extends _$NoticesController {
  /// Ids with a save in flight: a second tap must not send a second save.
  final Set<String> _saving = {};
  bool _savingAll = false;

  @override
  Future<NoticeFeed> build() => ref.watch(getNoticesProvider).call();

  /// Pull to refresh: reloads but keeps the current list on screen.
  /// A failure stays in `state`, so the page can show a snackbar.
  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // Already exposed through `state` as an AsyncError with old data.
    }
  }

  /// Marks [id] read at once, then saves. Returns false if the save failed
  /// and the notice was rolled back to unread.
  Future<bool> markAsRead(String id) => _saveOne(id, read: true);

  /// Marks [id] unread at once, then saves; rolls back like [markAsRead].
  Future<bool> markAsUnread(String id) => _saveOne(id, read: false);

  Future<bool> _saveOne(String id, {required bool read}) async {
    final notice = state.value?.notices.where((n) => n.id == id).firstOrNull;
    if (notice == null || notice.isRead == read || !_saving.add(id)) {
      return true;
    }

    _setRead({id}, read: read);
    try {
      await (read
          ? ref.read(markNoticeAsReadProvider).call(id)
          : ref.read(markNoticeAsUnreadProvider).call(id));
      return true;
    } on NoticeFailure {
      _setRead({id}, read: !read);
      return false;
    } finally {
      _saving.remove(id);
    }
  }

  /// Marks every unread notice read at once, then saves.
  /// Returns false if the save failed and exactly those were rolled back.
  Future<bool> markAllAsRead() async {
    final unreadIds = <String>{
      for (final n in state.value?.notices ?? const <Notice>[])
        if (!n.isRead) n.id,
    };
    if (unreadIds.isEmpty || _savingAll) return true;

    _savingAll = true;
    _setRead(unreadIds, read: true);
    try {
      await ref.read(markAllNoticesAsReadProvider).call();
      return true;
    } on NoticeFailure {
      _setRead(unreadIds, read: false);
      return false;
    } finally {
      _savingAll = false;
    }
  }

  /// Applies to the latest state, not a snapshot, so a rollback never
  /// undoes changes made while the save was in flight.
  void _setRead(Set<String> ids, {required bool read}) {
    final feed = state.value;
    if (!ref.mounted || feed == null) return;
    state = AsyncData(
      feed.copyWith(
        notices: [
          for (final n in feed.notices)
            ids.contains(n.id) ? n.copyWith(isRead: read) : n,
        ],
      ),
    );
  }
}
