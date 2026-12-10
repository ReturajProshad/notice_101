import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_view_providers.g.dart';

@riverpod
class SelectedFilter extends _$SelectedFilter {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void select(NoticeFilter filter) => state = filter;
}

/// Optional category on top of All / Unread; null shows every category.
@riverpod
class SelectedCategory extends _$SelectedCategory {
  @override
  NoticeCategory? build() => null;

  void toggle(NoticeCategory category) =>
      state = state == category ? null : category;
}

/// The one notice opened in place, if any.
@riverpod
class ExpandedNotice extends _$ExpandedNotice {
  @override
  String? build() => null;

  void toggle(String id) => state = state == id ? null : id;

  void close() => state = null;
}

@riverpod
int unreadCount(Ref ref) {
  final notices = ref.watch(noticesControllerProvider).value?.notices;
  return notices?.where((n) => !n.isRead).length ?? 0;
}

/// Filtered on the device, so switching chips is instant (no 5 s reload).
/// In Unread, the opened notice stays until it is closed.
@riverpod
List<Notice> visibleNotices(Ref ref) {
  final notices = ref.watch(noticesControllerProvider).value?.notices ?? [];
  final unreadOnly = ref.watch(selectedFilterProvider) == NoticeFilter.unread;
  final category = ref.watch(selectedCategoryProvider);
  final opened = ref.watch(expandedNoticeProvider);

  return [
    for (final n in notices)
      if ((category == null || n.category == category) &&
          (!unreadOnly || !n.isRead || n.id == opened))
        n,
  ];
}
