import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

/// Mock attachments use `demo://attachment/<id>` links. Instead of opening a
/// browser, we show their short demo content in a bottom sheet. The text
/// lives in the translation files under `attachment.<id>`.
class DemoAttachmentSheet extends StatelessWidget {
  const DemoAttachmentSheet({super.key, required this.id});

  final String id;

  static const scheme = 'demo';

  /// The attachment id for a demo link, or null for a real link.
  static String? idFrom(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null || uri.scheme != scheme || uri.pathSegments.isEmpty) {
      return null;
    }
    return uri.pathSegments.last;
  }

  static Future<void> show(BuildContext context, String id) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => DemoAttachmentSheet(id: id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.colors;
    final textStyles = context.textStyles;

    // Each line is "Topic: text".
    final lines = context
        .tr('attachment.$id.body')
        .split('\n')
        .where((line) => line.trim().isNotEmpty);

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(spacing.xl, 0, spacing.xl, spacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              context.tr('attachment.$id.title'),
              style: textStyles.titleLarge,
            ),
            SizedBox(height: spacing.md),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(spacing.md),
              decoration: BoxDecoration(
                color: colors.tertiaryContainer,
                borderRadius: BorderRadius.circular(spacing.radius),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: colors.onTertiaryContainer),
                  SizedBox(width: spacing.sm),
                  Expanded(
                    child: Text(
                      context.tr('attachment.demo_note'),
                      style: textStyles.bodyMedium?.copyWith(
                        color: colors.onTertiaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: spacing.lg),
            for (final line in lines) ...[
              _TopicLine(line: line),
              SizedBox(height: spacing.md),
            ],
          ],
        ),
      ),
    );
  }
}

class _TopicLine extends StatelessWidget {
  const _TopicLine({required this.line});

  final String line;

  @override
  Widget build(BuildContext context) {
    final style = context.textStyles.bodyMedium?.copyWith(height: 1.5);
    final split = line.indexOf(':');
    if (split <= 0) return Text(line, style: style);

    return Text.rich(
      TextSpan(
        style: style,
        children: [
          TextSpan(
            text: line.substring(0, split + 1),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          TextSpan(text: line.substring(split + 1)),
        ],
      ),
    );
  }
}
