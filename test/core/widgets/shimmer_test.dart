import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/widgets/skeleton/shimmer.dart';
import 'package:notice_101/core/widgets/skeleton/skeleton_box.dart';

void main() {
  Widget host({required bool reduceMotion}) => MaterialApp(
    theme: AppTheme.light,
    home: MediaQuery(
      data: MediaQueryData(disableAnimations: reduceMotion),
      child: const Scaffold(
        body: Shimmer(
          child: Column(
            children: [
              SkeletonBox(width: 40, height: 40),
              SkeletonLine(widthFactor: 0.5),
            ],
          ),
        ),
      ),
    ),
  );

  testWidgets('animates placeholders with a shader', (tester) async {
    await tester.pumpWidget(host(reduceMotion: false));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(ShaderMask), findsOneWidget);
    expect(find.byType(SkeletonBox), findsNWidgets(2));
  });

  testWidgets('shows still placeholders when motion is reduced', (
    tester,
  ) async {
    await tester.pumpWidget(host(reduceMotion: true));

    expect(find.byType(ShaderMask), findsNothing);
    expect(find.byType(SkeletonBox), findsNWidgets(2));
  });
}
