import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/notice.dart';

part 'notice_filter.freezed.dart';

/// The chips above the list: All / Unread / one category.
@freezed
sealed class NoticeFilter with _$NoticeFilter {
  const NoticeFilter._();

  const factory NoticeFilter.all() = AllNoticesFilter;
  const factory NoticeFilter.unread() = UnreadNoticesFilter;
  const factory NoticeFilter.category(NoticeCategory category) =
      CategoryNoticesFilter;

  bool matches(Notice notice) {
    return switch (this) {
      AllNoticesFilter() => true,
      UnreadNoticesFilter() => !notice.isRead,
      CategoryNoticesFilter(:final category) => notice.category == category,
    };
  }
}
