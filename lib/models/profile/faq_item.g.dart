// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'faq_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FaqItem _$FaqItemFromJson(Map<String, dynamic> json) => FaqItem(
  id: (json['id'] as num).toInt(),
  question: json['question'] as String,
  answer: json['answer'] as String,
  position: (json['position'] as num).toInt(),
  active: (json['active'] as num).toInt(),
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
);

Map<String, dynamic> _$FaqItemToJson(FaqItem instance) => <String, dynamic>{
  'id': instance.id,
  'question': instance.question,
  'answer': instance.answer,
  'position': instance.position,
  'active': instance.active,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};

FaqResponse _$FaqResponseFromJson(Map<String, dynamic> json) => FaqResponse(
  data: (json['data'] as List<dynamic>)
      .map((e) => FaqItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$FaqResponseToJson(FaqResponse instance) =>
    <String, dynamic>{'data': instance.data};
