import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/theme_context.dart';

/// Keeps content readable on tablets and desktop: at most
/// [maxContentWidth] wide and centred, with a minimum side gutter.
abstract final class Responsive {
  static const double maxContentWidth = 640;

  /// Side padding for a full-width scrollable, so its gutters still scroll.
  static EdgeInsets listPadding(BuildContext context, {double? vertical}) {
    final spacing = context.spacing;
    final width = MediaQuery.sizeOf(context).width;
    final side = math.max(spacing.lg, (width - maxContentWidth) / 2);
    return EdgeInsets.symmetric(
      horizontal: side,
      vertical: vertical ?? spacing.md,
    );
  }
}

/// Centres non-scrolling content within [Responsive.maxContentWidth].
class ResponsiveBody extends StatelessWidget {
  const ResponsiveBody({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.spacing.lg),
          child: child,
        ),
      ),
    );
  }
}
