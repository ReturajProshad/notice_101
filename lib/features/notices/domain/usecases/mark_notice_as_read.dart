import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

class MarkNoticeAsRead {
  const MarkNoticeAsRead(this._repository);

  final NoticeRepository _repository;

  Future<void> call(String id) => _repository.markAsRead(id);
}
