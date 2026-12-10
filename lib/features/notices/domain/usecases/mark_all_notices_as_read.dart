import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

class MarkAllNoticesAsRead {
  const MarkAllNoticesAsRead(this._repository);

  final NoticeRepository _repository;

  Future<int> call() => _repository.markAllAsRead();
}
