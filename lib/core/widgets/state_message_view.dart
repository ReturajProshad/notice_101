import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/theme_context.dart';
import 'package:notice_101/core/widgets/responsive.dart';

/// Centred icon, title, message and optional action, for empty and error
/// states. Scrollable so pull-to-refresh still works around it.
class StateMessageView extends StatelessWidget {
  const StateMessageView({
    required this.icon,
    required this.title,
    required this.message,
    this.tone = StateTone.neutral,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final IconData icon;
  final String title;
  final String message;
  final StateTone tone;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final (background, foreground) = switch (tone) {
      StateTone.neutral => (colors.primaryContainer, colors.primary),
      StateTone.error => (colors.errorContainer, colors.error),
    };

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: ResponsiveBody(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundColor: background,
                  child: Icon(icon, size: 32, color: foreground),
                ),
                SizedBox(height: spacing.lg),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: context.textStyles.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: spacing.xs),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: context.textStyles.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                if (actionLabel != null && onAction != null) ...[
                  SizedBox(height: spacing.lg),
                  FilledButton(onPressed: onAction, child: Text(actionLabel!)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum StateTone { neutral, error }
