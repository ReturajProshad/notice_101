import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/theme_context.dart';
import 'package:notice_101/core/widgets/responsive.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';

class NoticesList extends StatelessWidget {
  const NoticesList({
    required this.notices,
    required this.now,
    required this.onOpen,
    this.expandedId,
    super.key,
  });

  final List<Notice> notices;
  final DateTime now;
  final String? expandedId;
  final ValueChanged<Notice> onOpen;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: Responsive.listPadding(context),
      itemCount: notices.length,
      separatorBuilder: (_, _) => SizedBox(height: context.spacing.sm),
      itemBuilder: (_, index) {
        final notice = notices[index];
        return NoticeCard(
          key: ValueKey(notice.id),
          notice: notice,
          now: now,
          expanded: notice.id == expandedId,
          onTap: () => onOpen(notice),
        );
      },
    );
  }
}
