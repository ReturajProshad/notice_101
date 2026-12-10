import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/theme/theme_context.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/formatters/notice_labels.dart';
import 'package:notice_101/features/notices/presentation/widgets/category_style.dart';

/// One notice; tapping opens it in place. Unread stands out without colour
/// alone: bold title and a "New" label, while read cards fade back.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    required this.notice,
    required this.now,
    this.expanded = false,
    this.onTap,
    super.key,
  });

  final Notice notice;
  final DateTime now;
  final bool expanded;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final unread = !notice.isRead;
    final language = context.locale.languageCode;
    final meta =
        '${context.relativeTime(notice.publishedAt, now)}'
        ' · ${context.categoryLabel(notice.category)}';
    const iconSize = 40.0;

    return Semantics(
      container: true,
      button: true,
      expanded: expanded,
      label: unread ? context.tr(LocaleKeys.notices_badge_new) : null,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            // An opened notice stays fully readable even once it is read.
            opacity: unread || expanded ? 1 : 0.55,
            child: Padding(
              padding: EdgeInsets.all(spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: iconSize,
                        height: iconSize,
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
                      if (unread) ...[
                        SizedBox(width: spacing.sm),
                        const _NewBadge(),
                      ],
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.topCenter,
                    child: expanded
                        ? Padding(
                            padding: EdgeInsetsDirectional.only(
                              top: spacing.md,
                              start: iconSize + spacing.md,
                            ),
                            child: Text(
                              notice.body.resolve(language),
                              style: context.textStyles.bodyMedium,
                            ),
                          )
                        : const SizedBox(width: double.infinity),
                  ),
                ],
              ),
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
