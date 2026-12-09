import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/notice.dart';
import 'notice_filter.dart';
import 'notices_controller.dart';

part 'notice_list_ui_state.g.dart';

/// Which filter chip is selected.
@Riverpod(keepAlive: true)
class SelectedFilter extends _$SelectedFilter {
  @override
  NoticeFilter build() => const NoticeFilter.all();

  void select(NoticeFilter filter) {
    state = filter;
    // Close the open notice so it doesn't "stick" in the new tab.
    ref.read(expandedNoticeIdProvider.notifier).closeAll();
  }
}

/// Id of the notice that is currently open (expanded in place).
/// Only one notice is open at a time, like an accordion.
@Riverpod(keepAlive: true)
class ExpandedNoticeId extends _$ExpandedNoticeId {
  @override
  String? build() => null;

  void toggle(String id) => state = state == id ? null : id;

  void open(String id) => state = id;

  void close(String id) {
    if (state == id) state = null;
  }

  void closeAll() => state = null;
}

/// The list the screen shows, after applying the selected filter.
///
/// The open notice always stays visible. Without this, opening a notice in
/// the "Unread" tab would mark it read and make it disappear right away.
@riverpod
List<Notice> visibleNotices(Ref ref) {
  final notices = ref.watch(noticesControllerProvider).value ?? const [];
  final filter = ref.watch(selectedFilterProvider);
  final expandedId = ref.watch(expandedNoticeIdProvider);

  return notices
      .where((notice) => filter.matches(notice) || notice.id == expandedId)
      .toList();
}
