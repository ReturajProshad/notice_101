import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

part 'notice_feed.freezed.dart';

/// Notices plus the server clock. Ages like "2 h ago" use [serverTime],
/// so a phone with a wrong clock still shows sensible times.
@freezed
abstract class NoticeFeed with _$NoticeFeed {
  const factory NoticeFeed({
    required DateTime serverTime,
    required List<Notice> notices,
  }) = _NoticeFeed;
}
