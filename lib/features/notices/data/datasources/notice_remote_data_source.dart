import 'package:dio/dio.dart';
import 'package:notice_101/features/notices/data/models/mark_read_response_dto.dart';
import 'package:notice_101/features/notices/data/models/notices_response_dto.dart';

abstract final class NoticeEndpoints {
  static const String notices = '/notices';
  static const String readAll = '/notices/read-all';
  static String markRead(String id) => '/notices/$id/read';
}

/// Talks HTTP through Dio. It doesn't know (or care) that the server is fake.
class NoticeRemoteDataSource {
  const NoticeRemoteDataSource(this._dio);

  final Dio _dio;

  Future<NoticesResponseDto> fetchNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      NoticeEndpoints.notices,
      queryParameters: unreadOnly ? const {'filter': 'unread'} : null,
    );
    return NoticesResponseDto.fromJson(response.data!);
  }

  Future<MarkReadResponseDto> markAsRead(String id) async {
    final response = await _dio.post<Map<String, dynamic>>(
      NoticeEndpoints.markRead(id),
    );
    return MarkReadResponseDto.fromJson(response.data!);
  }

  Future<MarkReadResponseDto> markAsUnread(String id) async {
    final response = await _dio.delete<Map<String, dynamic>>(
      NoticeEndpoints.markRead(id),
    );
    return MarkReadResponseDto.fromJson(response.data!);
  }

  Future<ReadAllResponseDto> markAllAsRead() async {
    final response = await _dio.post<Map<String, dynamic>>(
      NoticeEndpoints.readAll,
    );
    return ReadAllResponseDto.fromJson(response.data!);
  }
}
