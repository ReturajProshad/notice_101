import 'package:freezed_annotation/freezed_annotation.dart';

part 'mark_read_response_dto.freezed.dart';
part 'mark_read_response_dto.g.dart';

/// `POST` / `DELETE /notices/{id}/read` → `{ id, is_read }`
@freezed
abstract class MarkReadResponseDto with _$MarkReadResponseDto {
  const factory MarkReadResponseDto({
    required String id,
    required bool isRead,
  }) = _MarkReadResponseDto;

  factory MarkReadResponseDto.fromJson(Map<String, dynamic> json) =>
      _$MarkReadResponseDtoFromJson(json);
}

/// `POST /notices/read-all` → `{ updated: <count> }`
@freezed
abstract class ReadAllResponseDto with _$ReadAllResponseDto {
  const factory ReadAllResponseDto({required int updated}) =
      _ReadAllResponseDto;

  factory ReadAllResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ReadAllResponseDtoFromJson(json);
}
