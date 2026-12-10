import 'package:notice_101/features/notices/di/notices_providers.dart';
import 'package:notice_101/features/notices/domain/entities/notice_feed.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_controller.g.dart';

/// Owns the notices list. Read state and filters arrive in Phase 4.
@riverpod
class NoticesController extends _$NoticesController {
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
}
