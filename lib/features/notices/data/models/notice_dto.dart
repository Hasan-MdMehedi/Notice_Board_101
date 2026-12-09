import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/notice.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

/// JSON shape of one notice, exactly as the API sends it.
/// snake_case keys are handled globally in build.yaml.
@freezed
abstract class NoticeDto with _$NoticeDto {
  const NoticeDto._();

  const factory NoticeDto({
    required String id,
    required String category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,
    String? attachmentUrl,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  Notice toDomain() {
    return Notice(
      id: id,
      category: NoticeCategory.fromName(category),
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: publishedAt.toLocal(),
      isRead: isRead,
      attachmentUrl: attachmentUrl,
    );
  }
}

/// Response of `GET /notices`.
@freezed
abstract class NoticesResponseDto with _$NoticesResponseDto {
  const factory NoticesResponseDto({
    required DateTime serverTime,
    required List<NoticeDto> notices,
  }) = _NoticesResponseDto;

  factory NoticesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NoticesResponseDtoFromJson(json);
}
