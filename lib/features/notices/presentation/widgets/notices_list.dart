import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/theme_context.dart';
import 'package:notice_101/core/widgets/responsive.dart';
import 'package:notice_101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';

class NoticesList extends StatelessWidget {
  const NoticesList({required this.feed, super.key});

  final NoticeFeed feed;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: Responsive.listPadding(context),
      itemCount: feed.notices.length,
      separatorBuilder: (_, _) => SizedBox(height: context.spacing.sm),
      itemBuilder: (_, index) {
        final notice = feed.notices[index];
        return NoticeCard(
          key: ValueKey(notice.id),
          notice: notice,
          now: feed.serverTime,
        );
      },
    );
  }
}
