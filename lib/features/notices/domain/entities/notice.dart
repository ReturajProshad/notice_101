import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/localized_text.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

part 'notice.freezed.dart';

@freezed
abstract class Notice with _$Notice {
  const factory Notice({
    required String id,
    required NoticeCategory category,
    required LocalizedText title,
    required LocalizedText body,
    required DateTime publishedAt,
    required bool isRead,
    String? attachmentUrl,
  }) = _Notice;

  const Notice._();

  bool get hasAttachment => attachmentUrl != null && attachmentUrl!.isNotEmpty;
}
