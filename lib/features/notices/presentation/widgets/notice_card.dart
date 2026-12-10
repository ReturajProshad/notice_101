import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/theme/theme_context.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/formatters/notice_labels.dart';
import 'package:notice_101/features/notices/presentation/widgets/category_style.dart';

/// One notice. Unread stands out without colour alone: bold title,
/// a "New" label, and read cards fade back.
class NoticeCard extends StatelessWidget {
  const NoticeCard({required this.notice, required this.now, super.key});

  final Notice notice;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final unread = !notice.isRead;
    final language = context.locale.languageCode;
    final meta =
        '${context.relativeTime(notice.publishedAt, now)}'
        ' · ${context.categoryLabel(notice.category)}';

    return Semantics(
      container: true,
      label: unread ? context.tr(LocaleKeys.notices_badge_new) : null,
      child: Card(
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 250),
          opacity: unread ? 1 : 0.55,
          child: Padding(
            padding: EdgeInsets.all(spacing.md),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(spacing.radiusSm),
                  ),
                  child: Icon(
                    notice.category.icon,
                    size: 22,
                    color: colors.primary,
                  ),
                ),
                SizedBox(width: spacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notice.title.resolve(language),
                        style: context.textStyles.titleSmall?.copyWith(
                          fontWeight: unread
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: spacing.xxs),
                      Text(
                        meta,
                        style: context.textStyles.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (unread) ...[SizedBox(width: spacing.sm), const _NewBadge()],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NewBadge extends StatelessWidget {
  const _NewBadge();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ExcludeSemantics(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: colors.primary,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: context.spacing.xs),
          Text(
            context.tr(LocaleKeys.notices_badge_new),
            style: context.textStyles.labelMedium?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
