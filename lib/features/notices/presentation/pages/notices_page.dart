import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/widgets/language_toggle.dart';
import 'package:notice_101/core/widgets/state_message_view.dart';
import 'package:notice_101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';
import 'package:notice_101/features/notices/presentation/formatters/notice_labels.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_list.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_skeleton.dart';

/// The app's single screen: loading, empty, error and list states.
class NoticesPage extends ConsumerWidget {
  const NoticesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);

    // A failed pull-to-refresh keeps the list and explains in a snackbar.
    ref.listen(noticesControllerProvider, (previous, next) {
      final refreshFailed =
          previous?.isLoading == true && next.hasError && next.hasValue;
      if (refreshFailed) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                context.tr(LocaleKeys.notices_error_refresh_failed),
              ),
            ),
          );
      }
    });

    final Widget body = switch (notices) {
      AsyncValue(value: final NoticeFeed feed) => RefreshIndicator(
        onRefresh: controller.refresh,
        child: feed.notices.isEmpty
            ? StateMessageView(
                icon: Icons.campaign_outlined,
                title: context.tr(LocaleKeys.notices_empty_title),
                message: context.tr(LocaleKeys.notices_empty_message),
              )
            : NoticesList(feed: feed),
      ),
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
        actions: const [LanguageToggle()],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: KeyedSubtree(key: ValueKey(body.runtimeType), child: body),
      ),
    );
  }
}
