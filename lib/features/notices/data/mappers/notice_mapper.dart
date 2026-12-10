import 'package:notice_101/features/notices/data/models/notice_dto.dart';
import 'package:notice_101/features/notices/data/models/notices_response_dto.dart';
import 'package:notice_101/features/notices/domain/entities/localized_text.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/entities/notice_feed.dart';

extension NoticeDtoMapper on NoticeDto {
  Notice toEntity() => Notice(
    id: id,
    category: _categoryFromWire(category),
    title: LocalizedText(en: titleEn, bn: titleBn),
    body: LocalizedText(en: bodyEn, bn: bodyBn),
    publishedAt: publishedAt,
    isRead: isRead,
    attachmentUrl: attachmentUrl,
  );
}

extension NoticesResponseDtoMapper on NoticesResponseDto {
  NoticeFeed toEntity() => NoticeFeed(
    serverTime: serverTime,
    notices: [for (final dto in notices) dto.toEntity()],
  );
}

/// Unknown categories from a newer server fall back to `general`
/// instead of crashing the list.
NoticeCategory _categoryFromWire(String value) => switch (value) {
  'exams' => NoticeCategory.exams,
  'classes' => NoticeCategory.classes,
  _ => NoticeCategory.general,
};
