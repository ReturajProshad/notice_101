import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_palette.dart';
import 'package:notice_101/core/theme/app_spacing.dart';
import 'package:notice_101/core/theme/app_theme.dart';

void main() {
  group('AppTheme', () {
    test('light theme uses the brief palette', () {
      final scheme = AppTheme.light.colorScheme;
      expect(scheme.brightness, Brightness.light);
      expect(scheme.primary, AppPalette.brand);
      expect(scheme.error, AppPalette.danger);
      expect(scheme.onSurface, AppPalette.ink);
    });

    test('dark theme is dark', () {
      expect(AppTheme.dark.colorScheme.brightness, Brightness.dark);
    });

    test('both themes expose spacing tokens', () {
      expect(AppTheme.light.extension<AppSpacing>(), isNotNull);
      expect(AppTheme.dark.extension<AppSpacing>(), isNotNull);
    });
  });
}
