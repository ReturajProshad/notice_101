import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/widgets/action_snack_bar.dart';
import 'package:notice_101/core/widgets/language_toggle.dart';
import 'package:notice_101/core/widgets/state_message_view.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_view_providers.dart';
import 'package:notice_101/features/notices/presentation/formatters/notice_labels.dart';
import 'package:notice_101/features/notices/presentation/widgets/debug_menu_button.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_filter_bar.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_list.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_skeleton.dart';

/// The app's single screen: loading, empty, error and list states.
class NoticesPage extends ConsumerWidget {
  const NoticesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(noticesControllerProvider);

    // A failed pull-to-refresh keeps the list and explains in a snackbar.
    ref.listen(noticesControllerProvider, (previous, next) {
      final refreshFailed =
          previous?.isLoading == true && next.hasError && next.hasValue;
      if (refreshFailed) {
        showActionSnackBar(
          ScaffoldMessenger.of(context),
          message: context.tr(LocaleKeys.notices_error_refresh_failed),
          actionLabel: context.tr(LocaleKeys.common_retry),
          onAction: () =>
              ref.read(noticesControllerProvider.notifier).refresh(),
        );
      }
    });

    final Widget body = switch (notices) {
      AsyncValue(value: final NoticeFeed feed) => _NoticesBody(feed: feed),
      // Riverpod keeps the old error while reloading; show progress instead.
      AsyncValue(isLoading: true) => const NoticesSkeleton(),
      AsyncValue(:final error?) => StateMessageView(
        icon: Icons.warning_amber_rounded,
        tone: StateTone.error,
        title: context.tr(LocaleKeys.notices_error_title),
        message: context.failureMessage(error),
        actionLabel: context.tr(LocaleKeys.common_retry),
        onAction: () => ref.invalidate(noticesControllerProvider),
      ),
      _ => const NoticesSkeleton(),
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr(LocaleKeys.notices_title)),
        actions: [
          if (notices.hasValue) const _MarkAllReadButton(),
          const LanguageToggle(),
          if (kDebugMode) const DebugMenuButton(),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: KeyedSubtree(key: ValueKey(body.runtimeType), child: body),
      ),
    );
  }
}

class _NoticesBody extends ConsumerWidget {
  const _NoticesBody({required this.feed});

  final NoticeFeed feed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visible = ref.watch(visibleNoticesProvider);

    final Widget content;
    if (feed.notices.isEmpty) {
      content = StateMessageView(
        icon: Icons.campaign_outlined,
        title: context.tr(LocaleKeys.notices_empty_title),
        message: context.tr(LocaleKeys.notices_empty_message),
      );
    } else if (visible.isEmpty &&
        ref.watch(selectedFilterProvider) == NoticeFilter.unread) {
      content = StateMessageView(
        icon: Icons.done_all_rounded,
        title: context.tr(LocaleKeys.notices_caught_up_title),
        message: context.tr(LocaleKeys.notices_caught_up_message),
      );
    } else if (visible.isEmpty) {
      content = StateMessageView(
        icon: Icons.filter_alt_off_outlined,
        title: context.tr(LocaleKeys.notices_no_match_title),
        message: context.tr(LocaleKeys.notices_no_match_message),
      );
    } else {
      content = NoticesList(
        notices: visible,
        now: feed.serverTime,
        expandedId: ref.watch(expandedNoticeProvider),
        onOpen: (notice) => _open(context, ref, notice),
        onToggleRead: (notice) => _toggleRead(context, ref, notice),
      );
    }

    return Column(
      children: [
        if (feed.notices.isNotEmpty) const NoticeFilterBar(),
        Expanded(
          child: RefreshIndicator(
            onRefresh: ref.read(noticesControllerProvider.notifier).refresh,
            child: content,
          ),
        ),
      ],
    );
  }

  /// Opens the notice in place and, if unread, marks it read at once.
  Future<void> _open(BuildContext context, WidgetRef ref, Notice notice) async {
    ref.read(expandedNoticeProvider.notifier).toggle(notice.id);
    if (!notice.isRead) await _setRead(context, ref, notice.id, read: true);
  }

  /// Swipe flips read / unread, then offers Undo once the save succeeds.
  Future<void> _toggleRead(
    BuildContext context,
    WidgetRef ref,
    Notice notice,
  ) async {
    final read = !notice.isRead;
    final messenger = ScaffoldMessenger.of(context);
    final done = context.tr(
      read ? LocaleKeys.notices_marked_read : LocaleKeys.notices_marked_unread,
    );
    final undoLabel = context.tr(LocaleKeys.common_undo);

    if (!await _setRead(context, ref, notice.id, read: read)) return;
    showActionSnackBar(
      messenger,
      message: done,
      actionLabel: undoLabel,
      onAction: () {
        if (context.mounted) _setRead(context, ref, notice.id, read: !read);
      },
    );
  }
}

class _MarkAllReadButton extends ConsumerWidget {
  const _MarkAllReadButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasUnread = ref.watch(unreadCountProvider) > 0;
    return TextButton(
      onPressed: hasUnread ? () => _markAllRead(context, ref) : null,
      child: Text(context.tr(LocaleKeys.notices_mark_all_read)),
    );
  }
}

Future<bool> _setRead(
  BuildContext context,
  WidgetRef ref,
  String id, {
  required bool read,
}) {
  final controller = ref.read(noticesControllerProvider.notifier);
  return _saveWithRollbackMessage(
    context,
    save: () => read ? controller.markAsRead(id) : controller.markAsUnread(id),
    failedKey: read
        ? LocaleKeys.notices_error_mark_read_failed
        : LocaleKeys.notices_error_mark_unread_failed,
    retry: () => _setRead(context, ref, id, read: read),
  );
}

Future<bool> _markAllRead(BuildContext context, WidgetRef ref) =>
    _saveWithRollbackMessage(
      context,
      save: () => ref.read(noticesControllerProvider.notifier).markAllAsRead(),
      failedKey: LocaleKeys.notices_error_mark_all_failed,
      retry: () => _markAllRead(context, ref),
    );

/// Runs an optimistic save; if it was rolled back, offers Retry.
/// The messenger and texts are read before the `await`, so no stale context.
Future<bool> _saveWithRollbackMessage(
  BuildContext context, {
  required Future<bool> Function() save,
  required String failedKey,
  required VoidCallback retry,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = context.tr(failedKey);
  final retryLabel = context.tr(LocaleKeys.common_retry);

  if (await save()) return true;
  showActionSnackBar(
    messenger,
    message: message,
    actionLabel: retryLabel,
    onAction: () {
      if (context.mounted) retry();
    },
  );
  return false;
}
