import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/widgets/responsive.dart';

void main() {
  Future<EdgeInsets> paddingAt(WidgetTester tester, double width) async {
    late EdgeInsets padding;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: MediaQuery(
          data: MediaQueryData(size: Size(width, 800)),
          child: Builder(
            builder: (context) {
              padding = Responsive.listPadding(context);
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    return padding;
  }

  testWidgets('phone width keeps the minimum gutter', (tester) async {
    expect((await paddingAt(tester, 390)).left, 16);
  });

  testWidgets('tablet width centres content at the max width', (tester) async {
    final padding = await paddingAt(tester, 1000);
    expect(padding.left, (1000 - Responsive.maxContentWidth) / 2);
    expect(padding.left, padding.right);
  });

  testWidgets('ResponsiveBody never grows past the max width', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const ResponsiveBody(child: SizedBox.expand(key: Key('body'))),
      ),
    );
    expect(
      tester.getSize(find.byKey(const Key('body'))).width,
      Responsive.maxContentWidth - 32,
    );
  });
}
