import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

enum NoticeCategory {
  classes,
  exams,
  general;

  /// Unknown categories from the API fall back to [general]
  /// instead of crashing the whole list.
  static NoticeCategory fromName(String name) {
    return NoticeCategory.values.firstWhere(
      (category) => category.name == name,
      orElse: () => NoticeCategory.general,
    );
  }
}

/// A notice as the app understands it. This is the clean model the UI uses;
/// it knows nothing about JSON or the API.
@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,
    String? attachmentUrl,
  }) = _Notice;

  String title(String languageCode) => languageCode == 'bn' ? titleBn : titleEn;

  String body(String languageCode) => languageCode == 'bn' ? bodyBn : bodyEn;

  bool get hasAttachment => attachmentUrl != null && attachmentUrl!.isNotEmpty;
}
