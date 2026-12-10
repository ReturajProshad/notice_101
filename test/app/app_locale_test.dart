import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/app/app.dart';
import 'package:notice_101/core/l10n/app_locales.dart';
import 'package:notice_101/features/notices/presentation/pages/notices_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    EasyLocalization.logger.enableBuildModes = [];
    await EasyLocalization.ensureInitialized();
  });

  Future<void> pumpApp(WidgetTester tester, Locale locale) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(
        EasyLocalization(
          supportedLocales: AppLocales.supported,
          path: AppLocales.path,
          fallbackLocale: AppLocales.en,
          startLocale: locale,
          saveLocale: false,
          child: const ProviderScope(child: NoticeApp()),
        ),
      );
      // Let easy_localization finish loading the JSON asset.
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
  }

  for (final locale in AppLocales.supported) {
    testWidgets('Material localizations resolve for $locale', (tester) async {
      await pumpApp(tester, locale);

      final context = tester.element(find.byType(NoticesPage));
      expect(MaterialLocalizations.of(context), isNotNull);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Bangla shows translated text', (tester) async {
    await pumpApp(tester, AppLocales.bn);
    expect(find.text('নোটিশ'), findsOneWidget);
  });
}
