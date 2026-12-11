import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/notice_exception.dart';
import '../controllers/notices_controller.dart';
import '../notice_actions.dart';
import '../widgets/message_view.dart';
import '../widgets/notice_list_view.dart';
import '../widgets/notice_skeleton_list.dart';
import '../widgets/notices_menu_button.dart';

/// The only screen: Loading (skeleton) -> Error (retry) or List.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  static const path = '/';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(noticesControllerProvider);
    final hasNotices = notices.value?.isNotEmpty ?? false;

    final Widget body;
    if (notices.hasValue) {
      body = const NoticeListView();
    } else if (notices.hasError && !notices.isLoading) {
      body = _ErrorView(error: notices.error);
    } else {
      // First load, or loading again after tapping Retry.
      body = const NoticeSkeletonList();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('notices.title')),
        actions: [
          if (hasNotices) const _MarkAllReadButton(),
          const NoticesMenuButton(),
        ],
      ),
      body: SafeArea(top: false, child: body),
    );
  }
}

class _MarkAllReadButton extends ConsumerWidget {
  const _MarkAllReadButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasUnread = ref.watch(unreadCountProvider) > 0;
    return TextButton(
      // Disabled when there is nothing to mark. While a save is running the
      // controller also ignores extra taps.
      onPressed: hasUnread
          ? () => NoticeActions(context, ref).markAllAsRead()
          : null,
      child: Text(context.tr('notices.mark_all_read')),
    );
  }
}

class _ErrorView extends ConsumerWidget {
  const _ErrorView({required this.error});

  final Object? error;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final error = this.error;
    final isOffline =
        error is NoticeException && error.type == NoticeErrorType.offline;

    return MessageView(
      icon: Icons.warning_amber_rounded,
      isError: true,
      title: context.tr('error.title'),
      message: context.tr(isOffline ? 'error.offline' : 'error.server'),
      actionLabel: context.tr('error.retry'),
      onAction: () => NoticeActions(context, ref).reload(),
    );
  }
}
