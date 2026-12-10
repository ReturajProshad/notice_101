import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_spacing.dart';

/// Short theme accessors, so widgets read `context.spacing.lg`
/// instead of repeating `Theme.of(context).extension<...>()!`.
extension ThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textStyles => Theme.of(this).textTheme;
  AppSpacing get spacing =>
      Theme.of(this).extension<AppSpacing>() ?? const AppSpacing();
}
