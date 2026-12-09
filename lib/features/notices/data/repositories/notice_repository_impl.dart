import 'package:dio/dio.dart';

import '../../domain/notice.dart';
import '../../domain/notice_exception.dart';
import '../../domain/notice_repository.dart';
import '../datasources/notice_remote_data_source.dart';
import '../datasources/read_state_local_data_source.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required NoticeRemoteDataSource remote,
    required ReadStateLocalDataSource local,
  }) : _remote = remote,
       _local = local;

  final NoticeRemoteDataSource _remote;
  final ReadStateLocalDataSource _local;

  @override
  Future<List<Notice>> getNotices() {
    return _guard(() async {
      final response = await _remote.fetchNotices();
      final savedFlags = _local.readFlags();

      final notices = response.notices.map((dto) {
        final notice = dto.toDomain();
        final savedIsRead = savedFlags[notice.id];
        return savedIsRead == null
            ? notice
            : notice.copyWith(isRead: savedIsRead);
      }).toList();

      notices.sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
      return notices;
    });
  }

  @override
  Future<void> markAsRead(String id) {
    return _guard(() async {
      await _remote.markAsRead(id);
      await _local.saveReadFlags({id: true});
    });
  }

  @override
  Future<void> markAsUnread(String id) {
    return _guard(() async {
      await _remote.markAsUnread(id);
      await _local.saveReadFlags({id: false});
    });
  }

  @override
  Future<void> markAllAsRead(List<String> ids) {
    return _guard(() async {
      await _remote.markAllAsRead();
      await _local.saveReadFlags({for (final id in ids) id: true});
    });
  }

  /// Turns any Dio / parsing error into a [NoticeException], so the layers
  /// above only deal with one simple error type.
  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      final isOffline =
          error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.connectionTimeout;
      throw NoticeException(
        isOffline ? NoticeErrorType.offline : NoticeErrorType.server,
      );
    } on NoticeException {
      rethrow;
    } catch (_) {
      // e.g. bad JSON from the server
      throw const NoticeException(NoticeErrorType.server);
    }
  }
}
