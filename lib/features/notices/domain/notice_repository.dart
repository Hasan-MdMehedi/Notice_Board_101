import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'notice.dart';

part 'notice_repository.g.dart';

/// What the app needs from "the notice backend".
///
/// Every method throws a [NoticeException] when it fails.
abstract interface class NoticeRepository {
  /// All notices, newest first.
  Future<List<Notice>> getNotices();

  Future<void> markAsRead(String id);

  /// Used by "swipe to mark unread" (bonus feature).
  Future<void> markAsUnread(String id);

  /// [ids] are the notices that were unread on screen. They are saved
  /// locally so the read state survives an app restart.
  Future<void> markAllAsRead(List<String> ids);
}

/// The presentation layer only depends on this provider.
/// The real implementation (from the data layer) is plugged in in main().
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError('noticeRepositoryProvider is overridden in main()');
}
