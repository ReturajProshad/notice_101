import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

class MarkNoticeAsUnread {
  const MarkNoticeAsUnread(this._repository);

  final NoticeRepository _repository;

  Future<void> call(String id) => _repository.markAsUnread(id);
}
