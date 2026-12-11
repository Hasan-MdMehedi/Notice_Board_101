import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/localized_format.dart';
import '../../domain/notice.dart';
import 'category_icon.dart';

/// One notice. Collapsed it shows title + meta, tapped it expands in place
/// to show the full text (there is no separate detail screen).
///
/// Unread vs read is shown in several ways, not only colour:
/// bold title + a "New" text label + a dot for unread,
/// regular weight and faded for read.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;
  final VoidCallback onAttachmentTap;

  static const _animationDuration = Duration(milliseconds: 220);

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.colors;
    final languageCode = context.locale.languageCode;
    final isUnread = !notice.isRead;

    final meta =
        '${context.relativeTime(notice.publishedAt)} · '
        '${context.tr('category.${notice.category.name}')}';

    return Semantics(
      button: true,
      expanded: isExpanded,
      label: context.tr(isUnread ? 'notice.unread_label' : 'notice.read_label'),
      hint: context.tr(
        isExpanded ? 'notice.tap_to_close' : 'notice.tap_to_open',
      ),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radius),
          side: BorderSide(
            color: isUnread
                ? colors.primary.withValues(alpha: 0.45)
                : colors.outlineVariant,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: AnimatedOpacity(
            duration: _animationDuration,
            // Read notices fade back, unless the user is reading one.
            opacity: notice.isRead && !isExpanded ? 0.55 : 1,
            child: Padding(
              padding: EdgeInsets.all(spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CategoryIcon(category: notice.category),
                      SizedBox(width: spacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notice.title(languageCode),
                              maxLines: isExpanded ? null : 2,
                              overflow: isExpanded
                                  ? TextOverflow.visible
                                  : TextOverflow.ellipsis,
                              style: context.textStyles.titleSmall?.copyWith(
                                fontWeight: isUnread
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: spacing.xs),
                            Text(
                              meta,
                              style: context.textStyles.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isUnread) ...[
                        SizedBox(width: spacing.sm),
                        const _NewLabel(),
                      ],
                    ],
                  ),
                  AnimatedSize(
                    duration: _animationDuration,
                    curve: Curves.easeOut,
                    alignment: Alignment.topCenter,
                    child: isExpanded
                        ? _ExpandedBody(
                            notice: notice,
                            onAttachmentTap: onAttachmentTap,
                          )
                        : const SizedBox(width: double.infinity),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NewLabel extends StatelessWidget {
  const _NewLabel();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: colors.primary,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: context.spacing.xs),
        Text(
          context.tr('notice.new'),
          style: context.textStyles.labelMedium?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _ExpandedBody extends StatelessWidget {
  const _ExpandedBody({required this.notice, required this.onAttachmentTap});

  final Notice notice;
  final VoidCallback onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return Padding(
      padding: EdgeInsets.only(top: spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(height: 1, color: context.colors.outlineVariant),
          SizedBox(height: spacing.md),
          Text(
            notice.body(context.locale.languageCode),
            style: context.textStyles.bodyMedium?.copyWith(height: 1.5),
          ),
          if (notice.hasAttachment) ...[
            SizedBox(height: spacing.md),
            ActionChip(
              avatar: const Icon(Icons.attach_file, size: 18),
              label: Text(context.tr('notice.attachment')),
              onPressed: onAttachmentTap,
            ),
          ],
        ],
      ),
    );
  }
}
