import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../controllers/notice_filter.dart';
import '../controllers/notice_list_ui_state.dart';
import '../controllers/notices_controller.dart';
import '../notice_actions.dart';
import 'message_view.dart';
import 'notice_filter_bar.dart';
import 'notice_tile.dart';

/// Shown once notices are loaded: filter chips + pull-to-refresh list,
/// or a friendly empty view.
class NoticeListView extends ConsumerWidget {
  const NoticeListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasAnyNotice = ref.watch(
      noticesControllerProvider.select(
        (value) => value.value?.isNotEmpty ?? false,
      ),
    );
    final visible = ref.watch(visibleNoticesProvider);
    final filter = ref.watch(selectedFilterProvider);
    final spacing = context.spacing;

    return Column(
      children: [
        if (hasAnyNotice) const NoticeFilterBar(),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => NoticeActions(context, ref).refresh(),
            child: visible.isEmpty
                ? _ScrollableEmptyView(
                    child: _emptyView(context, hasAnyNotice, filter),
                  )
                : ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      spacing.lg,
                      spacing.sm,
                      spacing.lg,
                      spacing.xxl,
                    ),
                    itemCount: visible.length,
                    separatorBuilder: (_, _) => SizedBox(height: spacing.md),
                    itemBuilder: (context, index) {
                      final notice = visible[index];
                      return NoticeTile(
                        key: ValueKey(notice.id),
                        notice: notice,
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }

  Widget _emptyView(
    BuildContext context,
    bool hasAnyNotice,
    NoticeFilter filter,
  ) {
    if (!hasAnyNotice) {
      return MessageView(
        icon: Icons.campaign_outlined,
        title: context.tr('empty.title'),
        message: context.tr('empty.message'),
      );
    }
    if (filter is UnreadNoticesFilter) {
      return MessageView(
        icon: Icons.task_alt,
        title: context.tr('empty.caught_up_title'),
        message: context.tr('empty.caught_up_message'),
      );
    }
    return MessageView(
      icon: Icons.inbox_outlined,
      title: context.tr('empty.category_title'),
      message: context.tr('empty.category_message'),
    );
  }
}

/// Empty views still need to scroll, otherwise pull-to-refresh can't start.
class _ScrollableEmptyView extends StatelessWidget {
  const _ScrollableEmptyView({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: child,
        ),
      ),
    );
  }
}
