import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/theme/theme_context.dart';
import 'package:notice_101/core/widgets/responsive.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_view_providers.dart';

/// All / Unread chips. The Unread chip carries the live unread count.
class NoticeFilterBar extends ConsumerWidget {
  const NoticeFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedFilterProvider);
    final unread = ref.watch(unreadCountProvider);
    void select(NoticeFilter filter) {
      ref.read(selectedFilterProvider.notifier).select(filter);
      ref.read(expandedNoticeProvider.notifier).close();
    }

    final padding = Responsive.listPadding(context, vertical: 0);

    return Container(
      // Full width, so the chips start at the left edge like the wireframe.
      width: double.infinity,
      padding: padding.copyWith(top: context.spacing.sm),
      child: Wrap(
        spacing: context.spacing.sm,
        runSpacing: context.spacing.sm,
        children: [
          ChoiceChip(
            label: Text(context.tr(LocaleKeys.notices_filter_all)),
            selected: selected == NoticeFilter.all,
            onSelected: (_) => select(NoticeFilter.all),
          ),
          ChoiceChip(
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(context.tr(LocaleKeys.notices_filter_unread)),
                if (unread > 0) ...[
                  SizedBox(width: context.spacing.xs),
                  _CountPill(
                    count: unread,
                    inverted: selected == NoticeFilter.unread,
                  ),
                ],
              ],
            ),
            selected: selected == NoticeFilter.unread,
            onSelected: (_) => select(NoticeFilter.unread),
          ),
        ],
      ),
    );
  }
}

class _CountPill extends StatelessWidget {
  const _CountPill({required this.count, required this.inverted});

  final int count;
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final code = context.locale.languageCode;
    final background = inverted ? colors.onPrimary : colors.primary;
    final foreground = inverted ? colors.primary : colors.onPrimary;

    return Semantics(
      label: context.tr(
        LocaleKeys.notices_unread_count,
        args: [count.toString()],
      ),
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: context.spacing.sm - 2),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(context.spacing.radiusPill),
        ),
        child: Text(
          NumberFormat.decimalPattern(code).format(count),
          style: context.textStyles.labelSmall?.copyWith(
            color: foreground,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
