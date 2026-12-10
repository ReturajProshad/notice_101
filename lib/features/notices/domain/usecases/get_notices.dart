import 'package:notice_101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

class GetNotices {
  const GetNotices(this._repository);

  final NoticeRepository _repository;

  Future<NoticeFeed> call({NoticeFilter filter = NoticeFilter.all}) =>
      _repository.getNotices(filter: filter);
}
