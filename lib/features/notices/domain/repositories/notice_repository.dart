import 'package:notice_101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';

/// Reads notices and saves their read state.
/// Every method throws only a `NoticeFailure` on error.
abstract interface class NoticeRepository {
  Future<NoticeFeed> getNotices({NoticeFilter filter = NoticeFilter.all});

  Future<void> markAsRead(String id);

  Future<void> markAsUnread(String id);

  /// Returns how many notices the server changed.
  Future<int> markAllAsRead();
}
