import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/theme/theme_context.dart';

/// Swipe either way to flip read / unread. The card springs back instead of
/// leaving, because a notice is never deleted.
class SwipeToToggleRead extends StatelessWidget {
  const SwipeToToggleRead({
    required this.id,
    required this.isRead,
    required this.onToggle,
    required this.child,
    super.key,
  });

  final String id;
  final bool isRead;
  final VoidCallback onToggle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final label = context.tr(
      isRead
          ? LocaleKeys.notices_swipe_mark_unread
          : LocaleKeys.notices_swipe_mark_read,
    );
    final icon = isRead
        ? Icons.mark_email_unread_outlined
        : Icons.mark_email_read_outlined;

    return Semantics(
      customSemanticsActions: {CustomSemanticsAction(label: label): onToggle},
      child: Dismissible(
        key: ValueKey('swipe-$id'),
        confirmDismiss: (_) async {
          onToggle();
          return false;
        },
        background: _SwipeBackground(
          icon: icon,
          label: label,
          alignment: AlignmentDirectional.centerStart,
        ),
        secondaryBackground: _SwipeBackground(
          icon: icon,
          label: label,
          alignment: AlignmentDirectional.centerEnd,
        ),
        child: child,
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({
    required this.icon,
    required this.label,
    required this.alignment,
  });

  final IconData icon;
  final String label;
  final AlignmentDirectional alignment;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: spacing.xl),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(spacing.radiusMd),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: colors.primary),
          SizedBox(width: spacing.sm),
          Text(
            label,
            style: context.textStyles.labelLarge?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
