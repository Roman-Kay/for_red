// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_code_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendCodeResponse _$SendCodeResponseFromJson(Map<String, dynamic> json) =>
    SendCodeResponse(
      code: (json['code'] as num).toInt(),
      message: json['message'] as String,
      nextSendAfter: (json['next_send_after'] as num?)?.toInt(),
      sendCountRemain: (json['send_count_remain'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SendCodeResponseToJson(SendCodeResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'next_send_after': instance.nextSendAfter,
      'send_count_remain': instance.sendCountRemain,
    };
