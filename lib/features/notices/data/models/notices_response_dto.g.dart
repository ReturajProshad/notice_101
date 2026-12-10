// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticesResponseDto _$NoticesResponseDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_NoticesResponseDto', json, ($checkedConvert) {
      final val = _NoticesResponseDto(
        serverTime: $checkedConvert(
          'server_time',
          (v) => DateTime.parse(v as String),
        ),
        notices: $checkedConvert(
          'notices',
          (v) => (v as List<dynamic>)
              .map((e) => NoticeDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'serverTime': 'server_time'});

Map<String, dynamic> _$NoticesResponseDtoToJson(_NoticesResponseDto instance) =>
    <String, dynamic>{
      'server_time': instance.serverTime.toIso8601String(),
      'notices': instance.notices.map((e) => e.toJson()).toList(),
    };
