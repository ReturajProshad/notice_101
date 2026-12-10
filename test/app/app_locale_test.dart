import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/app_locales.dart';
import 'package:notice_101/features/notices/presentation/pages/notices_page.dart';

import '../helpers/pump_app.dart';

void main() {
  for (final locale in AppLocales.supported) {
    testWidgets('Material localizations resolve for $locale', (tester) async {
      await pumpNoticeApp(
        tester,
        repository: FakeNoticeRepository(),
        locale: locale,
      );

      final context = tester.element(find.byType(NoticesPage));
      expect(MaterialLocalizations.of(context), isNotNull);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Bangla shows translated text', (tester) async {
    await pumpNoticeApp(
      tester,
      repository: FakeNoticeRepository(),
      locale: AppLocales.bn,
    );
    expect(find.text('নোটিশ'), findsOneWidget);
  });

  testWidgets('toggling language updates already-built text', (tester) async {
    await pumpNoticeApp(tester, repository: FakeNoticeRepository());
    expect(find.text('Notices'), findsOneWidget);

    await tester.tap(find.text('বাং'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('নোটিশ'), findsOneWidget);
    expect(find.text('EN'), findsOneWidget);
  });
}
