import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/theme/theme_context.dart';
import 'package:notice_101/core/widgets/responsive.dart';
import 'package:notice_101/core/widgets/skeleton/shimmer.dart';
import 'package:notice_101/core/widgets/skeleton/skeleton_box.dart';

/// Loading placeholder shaped like the notice list (see the wireframe).
class NoticesSkeleton extends StatelessWidget {
  const NoticesSkeleton({this.itemCount = 6, super.key});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Semantics(
      label: context.tr(LocaleKeys.notices_loading),
      child: ExcludeSemantics(
        child: Shimmer(
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            padding: Responsive.listPadding(context),
            itemCount: itemCount,
            separatorBuilder: (_, _) => SizedBox(height: spacing.lg),
            itemBuilder: (_, _) => const NoticeCardSkeleton(),
          ),
        ),
      ),
    );
  }
}

class NoticeCardSkeleton extends StatelessWidget {
  const NoticeCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: spacing.xs),
      child: Row(
        children: [
          SkeletonBox(width: 40, height: 40, radius: spacing.radiusSm),
          SizedBox(width: spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SkeletonLine(widthFactor: 0.75, height: 14),
                SizedBox(height: spacing.sm),
                const SkeletonLine(widthFactor: 0.4, height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
