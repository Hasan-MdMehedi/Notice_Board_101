import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/notice.dart';
import '../../domain/notice_exception.dart';
import '../../domain/notice_repository.dart';

part 'notices_controller.g.dart';

/// Holds the full notice list and every read/unread change.
///
/// All changes are *optimistic*: the UI updates first, then we save.
/// If the save fails we put the old value back (rollback) and return
/// `false`, so the screen can show a friendly snackbar with Retry.
@Riverpod(keepAlive: true)
class NoticesController extends _$NoticesController {
  /// Saves in progress: notice id -> the read state being saved.
  /// A second tap asking for the same state is ignored (double tap guard),
  /// but an opposite request (like Undo) is still allowed.
  final _pendingSaves = <String, bool>{};
  bool _isMarkingAll = false;

  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  @override
  Future<List<Notice>> build() {
    return ref.watch(noticeRepositoryProvider).getNotices();
  }

  /// Retry from the error screen: shows the skeleton and loads again.
  Future<void> reload() async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(_repository.getNotices);
    if (ref.mounted) state = result;
  }

  /// Pull to refresh: keeps the current list on screen while loading.
  /// Returns `false` when it failed, so the screen can tell the user.
  Future<bool> refresh() async {
    try {
      final notices = await _repository.getNotices();
      if (ref.mounted) state = AsyncData(notices);
      return true;
    } on NoticeException catch (error, stackTrace) {
      // Only replace the screen with the error view if there is nothing
      // to show. Otherwise keep the old list.
      if (ref.mounted && !state.hasValue) state = AsyncError(error, stackTrace);
      return false;
    }
  }

  Future<bool> markAsRead(String id) => _setReadState(id, isRead: true);

  Future<bool> markAsUnread(String id) => _setReadState(id, isRead: false);

  Future<bool> markAllAsRead() async {
    final unreadIds = [
      for (final notice in state.value ?? const <Notice>[])
        if (!notice.isRead) notice.id,
    ];
    if (unreadIds.isEmpty || _isMarkingAll) return true;

    _isMarkingAll = true;
    _updateReadFlags(unreadIds.toSet(), isRead: true); // optimistic
    try {
      await _repository.markAllAsRead(unreadIds);
      return true;
    } on NoticeException {
      _updateReadFlags(unreadIds.toSet(), isRead: false); // rollback
      return false;
    } finally {
      _isMarkingAll = false;
    }
  }

  Future<bool> _setReadState(String id, {required bool isRead}) async {
    final notice = state.value?.where((n) => n.id == id).firstOrNull;
    if (notice == null || notice.isRead == isRead) return true; // no change
    if (_pendingSaves[id] == isRead) return true; // double tap, already saving

    _pendingSaves[id] = isRead;
    _updateReadFlags({id}, isRead: isRead); // optimistic
    try {
      if (isRead) {
        await _repository.markAsRead(id);
      } else {
        await _repository.markAsUnread(id);
      }
      return true;
    } on NoticeException {
      _updateReadFlags({id}, isRead: !isRead); // rollback
      return false;
    } finally {
      if (_pendingSaves[id] == isRead) _pendingSaves.remove(id);
    }
  }

  void _updateReadFlags(Set<String> ids, {required bool isRead}) {
    if (!ref.mounted) return;
    final current = state.value;
    if (current == null) return;
    state = AsyncData([
      for (final notice in current)
        ids.contains(notice.id) ? notice.copyWith(isRead: isRead) : notice,
    ]);
  }
}

/// Number for the unread badge. Updates the moment a notice is opened.
@riverpod
int unreadCount(Ref ref) {
  final notices = ref.watch(noticesControllerProvider).value ?? const [];
  return notices.where((notice) => !notice.isRead).length;
}
