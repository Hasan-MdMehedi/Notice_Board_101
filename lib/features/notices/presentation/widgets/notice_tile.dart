import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/notice.dart';
import '../controllers/notice_list_ui_state.dart';
import '../notice_actions.dart';
import 'demo_attachment_sheet.dart';
import 'notice_card.dart';

/// A [NoticeCard] connected to state: tap to open, swipe to toggle read.
class NoticeTile extends ConsumerWidget {
  const NoticeTile({super.key, required this.notice});

  final Notice notice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isExpanded = ref.watch(
      expandedNoticeIdProvider.select((id) => id == notice.id),
    );

    return Dismissible(
      key: ValueKey('dismiss-${notice.id}'),
      background: _SwipeBackground(notice: notice, alignStart: true),
      secondaryBackground: _SwipeBackground(notice: notice, alignStart: false),
      // We never remove the card. The swipe only flips read/unread,
      // so we start the change and let the card slide back.
      confirmDismiss: (_) async {
        NoticeActions(context, ref).toggleReadBySwipe(notice);
        return false;
      },
      child: NoticeCard(
        notice: notice,
        isExpanded: isExpanded,
        onTap: () => NoticeActions(context, ref).toggleOpen(notice),
        onAttachmentTap: () => _openAttachment(context, ref),
      ),
    );
  }

  void _openAttachment(BuildContext context, WidgetRef ref) {
    final url = notice.attachmentUrl!;
    final demoId = DemoAttachmentSheet.idFrom(url);
    if (demoId != null) {
      DemoAttachmentSheet.show(context, demoId);
    } else {
      NoticeActions(context, ref).openAttachment(url);
    }
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({required this.notice, required this.alignStart});

  final Notice notice;
  final bool alignStart;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.colors;
    final label = context.tr(
      notice.isRead ? 'notice.swipe_mark_unread' : 'notice.swipe_mark_read',
    );
    final icon = notice.isRead
        ? Icons.mark_email_unread_outlined
        : Icons.mark_email_read_outlined;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: spacing.xl),
      alignment: alignStart
          ? AlignmentDirectional.centerStart
          : AlignmentDirectional.centerEnd,
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(spacing.radius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: colors.primary),
          SizedBox(width: spacing.sm),
          Text(
            label,
            style: context.textStyles.labelLarge?.copyWith(
              color: colors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
