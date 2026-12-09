import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Formatting helpers that respect the current language.
extension LocalizedFormatX on BuildContext {
  bool get isBangla => locale.languageCode == 'bn';

  /// "12" -> "১২" when the app is in Bangla.
  String localizedDigits(Object value) {
    final text = value.toString();
    if (!isBangla) return text;
    const bnDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    return text.replaceAllMapped(
      RegExp('[0-9]'),
      (match) => bnDigits[int.parse(match[0]!)],
    );
  }

  /// Short, human friendly time like the wireframe:
  /// "Just now", "5 min ago", "2 h ago", "Yesterday", "Mon", "12 Nov".
  String relativeTime(DateTime time, {DateTime? now}) {
    final current = now ?? DateTime.now();
    final diff = current.difference(time);

    if (diff.inMinutes < 1) return this.tr('time.just_now');
    if (diff.inHours < 1) {
      return this.tr(
        'time.minutes_ago',
        args: [localizedDigits(diff.inMinutes)],
      );
    }

    final today = DateUtils.dateOnly(current);
    final day = DateUtils.dateOnly(time);
    final daysAgo = today.difference(day).inDays;

    if (daysAgo == 0) {
      return this.tr('time.hours_ago', args: [localizedDigits(diff.inHours)]);
    }
    if (daysAgo == 1) return this.tr('time.yesterday');
    if (daysAgo < 7) return this.tr('time.weekday.${time.weekday}');

    final month = this.tr('time.month.${time.month}');
    return '${localizedDigits(time.day)} $month';
  }
}
