import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/theme_context.dart';

/// A solid placeholder block. Wrap a group of these in a `Shimmer`.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({this.width, this.height, this.radius, super.key});

  final double? width;
  final double? height;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(radius ?? context.spacing.radiusSm),
      ),
    );
  }
}

/// A text-line placeholder that takes [widthFactor] of the available width.
class SkeletonLine extends StatelessWidget {
  const SkeletonLine({this.widthFactor = 1, this.height = 12, super.key});

  final double widthFactor;
  final double height;

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      alignment: AlignmentDirectional.centerStart,
      widthFactor: widthFactor,
      child: SkeletonBox(height: height, radius: height / 2),
    );
  }
}
