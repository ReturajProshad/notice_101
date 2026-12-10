// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mark_read_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MarkReadResponseDto _$MarkReadResponseDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_MarkReadResponseDto', json, ($checkedConvert) {
      final val = _MarkReadResponseDto(
        id: $checkedConvert('id', (v) => v as String),
        isRead: $checkedConvert('is_read', (v) => v as bool),
      );
      return val;
    }, fieldKeyMap: const {'isRead': 'is_read'});

Map<String, dynamic> _$MarkReadResponseDtoToJson(
  _MarkReadResponseDto instance,
) => <String, dynamic>{'id': instance.id, 'is_read': instance.isRead};

_ReadAllResponseDto _$ReadAllResponseDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ReadAllResponseDto', json, ($checkedConvert) {
      final val = _ReadAllResponseDto(
        updated: $checkedConvert('updated', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$ReadAllResponseDtoToJson(_ReadAllResponseDto instance) =>
    <String, dynamic>{'updated': instance.updated};
