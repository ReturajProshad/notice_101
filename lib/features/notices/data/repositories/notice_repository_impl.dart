import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:notice_101/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_101/features/notices/data/mappers/notice_mapper.dart';
import 'package:notice_101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

/// Merges server notices with read state saved on the device:
/// a notice is read if either side says so, so reads survive a restart.
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({required this._remote, required this._local});

  final NoticeRemoteDataSource _remote;
  final NoticeLocalDataSource _local;

  /// Every id seen so far, so "mark all read" can save them on the device
  /// (the read-all endpoint only returns a count).
  final Set<String> _knownIds = {};

  @override
  Future<NoticeFeed> getNotices({NoticeFilter filter = NoticeFilter.all}) =>
      _guard(() async {
        final response = await _remote.fetchNotices(
          unreadOnly: filter == NoticeFilter.unread,
        );
        final readOnDevice = await _local.readIds();
        final feed = response.toEntity();
        _knownIds.addAll(feed.notices.map((n) => n.id));

        final merged = [
          for (final notice in feed.notices)
            readOnDevice.contains(notice.id)
                ? notice.copyWith(isRead: true)
                : notice,
        ];
        return feed.copyWith(
          notices: filter == NoticeFilter.unread
              ? merged.where((n) => !n.isRead).toList()
              : merged,
        );
      });

  @override
  Future<void> markAsRead(String id) => _guard(() async {
    await _remote.markAsRead(id);
    await _saveLocally([id]);
  });

  @override
  Future<int> markAllAsRead() => _guard(() async {
    final result = await _remote.markAllAsRead();
    await _saveLocally(_knownIds);
    return result.updated;
  });

  /// The server already accepted the change, so a failed local write must
  /// not roll back the UI. Log it and move on.
  Future<void> _saveLocally(Iterable<String> ids) async {
    try {
      await _local.addReadIds(ids);
    } on Exception catch (error, stack) {
      developer.log(
        'Could not save read state on device',
        name: 'NoticeRepository',
        error: error,
        stackTrace: stack,
      );
    }
  }

  /// Turns every transport or parsing error into a [NoticeFailure].
  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } on DioException catch (error) {
      throw _fromDio(error);
    } on CheckedFromJsonException catch (error) {
      throw NoticeUnexpectedFailure(error);
    } on FormatException catch (error) {
      throw NoticeUnexpectedFailure(error);
    }
  }

  NoticeFailure _fromDio(DioException error) => switch (error.type) {
    DioExceptionType.connectionError ||
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout => const NoticeNetworkFailure(),
    DioExceptionType.badResponse => NoticeServerFailure(
      error.response?.statusCode,
    ),
    _ => NoticeUnexpectedFailure(error),
  };
}
