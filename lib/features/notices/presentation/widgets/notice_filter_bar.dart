import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/localized_format.dart';
import '../../domain/notice.dart';
import '../controllers/notice_filter.dart';
import '../controllers/notice_list_ui_state.dart';
import '../controllers/notices_controller.dart';

/// All / Unread (with count badge) / category chips.
class NoticeFilterBar extends ConsumerWidget {
  const NoticeFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedFilterProvider);
    final unreadCount = ref.watch(unreadCountProvider);
    final spacing = context.spacing;

    void select(NoticeFilter filter) {
      ref.read(selectedFilterProvider.notifier).select(filter);
    }

    final filters = <(NoticeFilter, String)>[
      (const NoticeFilter.all(), context.tr('filters.all')),
      (const NoticeFilter.unread(), context.tr('filters.unread')),
      for (final category in NoticeCategory.values)
        (
          NoticeFilter.category(category),
          context.tr('category.${category.name}'),
        ),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(
        horizontal: spacing.lg,
        vertical: spacing.sm,
      ),
      child: Row(
        children: [
          for (final (filter, label) in filters) ...[
            _FilterChip(
              label: label,
              isSelected: filter == selected,
              badgeCount: filter is UnreadNoticesFilter ? unreadCount : null,
              onSelected: () => select(filter),
            ),
            SizedBox(width: spacing.sm),
          ],
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onSelected,
    this.badgeCount,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onSelected;
  final int? badgeCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final showBadge = badgeCount != null && badgeCount! > 0;

    return Semantics(
      label: showBadge
          ? context.tr(
              'filters.unread_count',
              args: [context.localizedDigits(badgeCount!)],
            )
          : null,
      child: ChoiceChip(
        selected: isSelected,
        onSelected: (_) => onSelected(),
        side: BorderSide(color: isSelected ? colors.primary : colors.outline),
        labelStyle: TextStyle(
          color: isSelected ? colors.onPrimary : colors.onSurface,
          fontWeight: FontWeight.w600,
        ),
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label),
            if (showBadge) ...[
              SizedBox(width: context.spacing.xs),
              Badge(
                label: Text(context.localizedDigits(badgeCount!)),
                backgroundColor: isSelected ? colors.onPrimary : colors.primary,
                textColor: isSelected ? colors.primary : colors.onPrimary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
