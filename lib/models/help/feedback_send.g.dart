// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_send.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeedbackSendRequest _$FeedbackSendRequestFromJson(Map<String, dynamic> json) =>
    FeedbackSendRequest(
      type: json['type'] as String,
      name: json['name'] as String,
      telephone: json['telephone'] as String,
      email: json['email'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$FeedbackSendRequestToJson(
  FeedbackSendRequest instance,
) => <String, dynamic>{
  'type': instance.type,
  'name': instance.name,
  'telephone': instance.telephone,
  'email': instance.email,
  'message': instance.message,
};

FeedbackData _$FeedbackDataFromJson(Map<String, dynamic> json) => FeedbackData(
  id: (json['id'] as num).toInt(),
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
);

Map<String, dynamic> _$FeedbackDataToJson(FeedbackData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

FeedbackSendResponse _$FeedbackSendResponseFromJson(
  Map<String, dynamic> json,
) => FeedbackSendResponse(
  code: (json['code'] as num).toInt(),
  message: json['message'] as String,
  feedback: FeedbackData.fromJson(json['feedback'] as Map<String, dynamic>),
);

Map<String, dynamic> _$FeedbackSendResponseToJson(
  FeedbackSendResponse instance,
) => <String, dynamic>{
  'code': instance.code,
  'message': instance.message,
  'feedback': instance.feedback,
};
