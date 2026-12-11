import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/notice.dart';

/// Small tinted square with an icon per category (left side of each card).
class CategoryIcon extends StatelessWidget {
  const CategoryIcon({super.key, required this.category});

  final NoticeCategory category;

  static const double size = 40;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: colors.primaryContainer,
          borderRadius: BorderRadius.circular(context.spacing.sm),
        ),
        child: Icon(_iconFor(category), size: 22, color: colors.primary),
      ),
    );
  }

  IconData _iconFor(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.classes => Icons.videocam_outlined,
      NoticeCategory.exams => Icons.assignment_outlined,
      NoticeCategory.general => Icons.campaign_outlined,
    };
  }
}
