import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

extension CategoryStyle on NoticeCategory {
  IconData get icon => switch (this) {
    NoticeCategory.exams => Icons.campaign_outlined,
    NoticeCategory.classes => Icons.videocam_outlined,
    NoticeCategory.general => Icons.description_outlined,
  };
}
