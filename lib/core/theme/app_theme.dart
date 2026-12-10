import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_palette.dart';
import 'package:notice_101/core/theme/app_spacing.dart';

/// Builds the light and dark [ThemeData] from the brief's palette.
abstract final class AppTheme {
  static const AppSpacing _spacing = AppSpacing();

  static final ThemeData light = _build(
    const ColorScheme(
      brightness: Brightness.light,
      primary: AppPalette.brand,
      onPrimary: AppPalette.white,
      primaryContainer: AppPalette.brandSoft,
      onPrimaryContainer: AppPalette.ink,
      secondary: AppPalette.brand,
      onSecondary: AppPalette.white,
      error: AppPalette.danger,
      onError: AppPalette.white,
      errorContainer: Color(0xFFFDECEC),
      onErrorContainer: AppPalette.ink,
      surface: AppPalette.white,
      onSurface: AppPalette.ink,
      onSurfaceVariant: AppPalette.slate,
      surfaceContainerLow: AppPalette.mist,
      surfaceContainerHighest: AppPalette.placeholder,
      outline: AppPalette.line,
      outlineVariant: AppPalette.lineSoft,
      inverseSurface: AppPalette.ink,
      onInverseSurface: AppPalette.white,
      inversePrimary: AppPalette.retryAccent,
    ),
  );

  static final ThemeData dark = _build(
    const ColorScheme(
      brightness: Brightness.dark,
      primary: AppPalette.brandOnDark,
      onPrimary: AppPalette.ink,
      primaryContainer: AppPalette.brandSoftDark,
      onPrimaryContainer: AppPalette.brandSoft,
      secondary: AppPalette.brandOnDark,
      onSecondary: AppPalette.ink,
      error: AppPalette.dangerOnDark,
      onError: AppPalette.ink,
      errorContainer: Color(0xFF3A1A1C),
      onErrorContainer: AppPalette.nightText,
      surface: AppPalette.night,
      onSurface: AppPalette.nightText,
      onSurfaceVariant: AppPalette.nightMuted,
      surfaceContainerLow: AppPalette.nightRaised,
      surfaceContainerHighest: AppPalette.nightLine,
      outline: AppPalette.nightLine,
      outlineVariant: AppPalette.nightRaised,
      inverseSurface: AppPalette.brandSoft,
      onInverseSurface: AppPalette.ink,
      inversePrimary: AppPalette.brand,
    ),
  );

  static ThemeData _build(ColorScheme scheme) {
    final base = ThemeData(colorScheme: scheme, useMaterial3: true);
    final text = base.textTheme.apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    );

    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      textTheme: text,
      extensions: const [_spacing],
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_spacing.radiusMd),
          side: BorderSide(color: scheme.outline),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.surface,
        selectedColor: scheme.primary,
        side: BorderSide(color: scheme.outline),
        // State-aware, so Choice and Filter chips both read on the fill.
        labelStyle: text.labelLarge?.copyWith(
          color: WidgetStateColor.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? scheme.onPrimary
                : scheme.onSurfaceVariant,
          ),
        ),
        secondaryLabelStyle: text.labelLarge?.copyWith(color: scheme.onPrimary),
        checkmarkColor: scheme.onPrimary,
        showCheckmark: false,
        shape: StadiumBorder(side: BorderSide(color: scheme.outline)),
        padding: EdgeInsets.symmetric(horizontal: _spacing.xs),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: text.bodyMedium?.copyWith(
          color: scheme.onInverseSurface,
        ),
        actionTextColor: scheme.inversePrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_spacing.radiusSm),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: const StadiumBorder(),
          padding: EdgeInsets.symmetric(
            horizontal: _spacing.xl,
            vertical: _spacing.sm,
          ),
        ),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant),
    );
  }
}
