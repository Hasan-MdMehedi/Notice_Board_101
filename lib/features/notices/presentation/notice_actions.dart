import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../domain/notice.dart';
import 'controllers/notice_list_ui_state.dart';
import 'controllers/notices_controller.dart';

/// Everything the user can *do* on the notices screen, in one place.
///
/// The widgets stay simple (they just call these methods) and the snackbar
/// logic for failures / undo is not repeated in every widget.
///
/// Everything needed is grabbed up front, because the widget that called
/// us may be gone after an `await` (for example a card that left the
/// "Unread" tab). We use the global `tr()` for the same reason: it does not
/// need a BuildContext.
class NoticeActions {
  NoticeActions(BuildContext context, WidgetRef ref)
    : _controller = ref.read(noticesControllerProvider.notifier),
      _expanded = ref.read(expandedNoticeIdProvider.notifier),
      _expandedId = ref.read(expandedNoticeIdProvider),
      _messenger = ScaffoldMessenger.of(context);

  final NoticesController _controller;
  final ExpandedNoticeId _expanded;
  final String? _expandedId;
  final ScaffoldMessengerState _messenger;

  /// Tap on a card: open it in place and mark it read straight away.
  /// Tapping an open card closes it again.
  Future<void> toggleOpen(Notice notice) async {
    final wasOpen = _expandedId == notice.id;
    _expanded.toggle(notice.id);
    if (!wasOpen && !notice.isRead) await _markAsRead(notice.id);
  }

  Future<void> _markAsRead(String id) async {
    final saved = await _controller.markAsRead(id);
    if (saved) return;

    // Rollback already happened in the controller (the notice is unread
    // again). Close it and offer a retry.
    _expanded.close(id);
    _showSnackBar(
      tr('snackbar.mark_read_failed'),
      actionLabel: tr('snackbar.retry'),
      onAction: () {
        _expanded.open(id);
        _markAsRead(id);
      },
    );
  }

  Future<void> markAllAsRead() async {
    final saved = await _controller.markAllAsRead();
    if (saved) return;
    _showSnackBar(
      tr('snackbar.mark_all_failed'),
      actionLabel: tr('snackbar.retry'),
      onAction: markAllAsRead,
    );
  }

  /// Swipe on a card (bonus): flips read/unread and offers Undo.
  Future<void> toggleReadBySwipe(Notice notice) async {
    final markRead = !notice.isRead;
    _showSnackBar(
      tr(markRead ? 'snackbar.marked_read' : 'snackbar.marked_unread'),
      actionLabel: tr('snackbar.undo'),
      onAction: () => _saveReadState(notice.id, isRead: notice.isRead),
    );
    await _saveReadState(notice.id, isRead: markRead);
  }

  Future<void> _saveReadState(String id, {required bool isRead}) async {
    final saved = isRead
        ? await _controller.markAsRead(id)
        : await _controller.markAsUnread(id);
    if (saved) return;
    _showSnackBar(
      tr('snackbar.update_failed'),
      actionLabel: tr('snackbar.retry'),
      onAction: () => _saveReadState(id, isRead: isRead),
    );
  }

  /// Pull to refresh.
  Future<void> refresh() async {
    final refreshed = await _controller.refresh();
    if (!refreshed) _showSnackBar(tr('error.refresh_failed'));
  }

  /// Retry button on the error view.
  Future<void> reload() => _controller.reload();

  Future<void> openAttachment(String url) async {
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } on Exception {
      opened = false;
    }
    if (!opened) _showSnackBar(tr('snackbar.link_failed'));
  }

  void _showSnackBar(
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    _messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: actionLabel == null || onAction == null
              ? null
              : SnackBarAction(label: actionLabel, onPressed: onAction),
        ),
      );
  }
}
