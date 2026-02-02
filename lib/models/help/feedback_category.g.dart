// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeedbackCategory _$FeedbackCategoryFromJson(Map<String, dynamic> json) =>
    FeedbackCategory(
      value: json['value'] as String,
      title: json['title'] as String,
    );

Map<String, dynamic> _$FeedbackCategoryToJson(FeedbackCategory instance) =>
    <String, dynamic>{'value': instance.value, 'title': instance.title};

FeedbackCategoriesResponse _$FeedbackCategoriesResponseFromJson(
  Map<String, dynamic> json,
) => FeedbackCategoriesResponse(
  data: (json['data'] as List<dynamic>)
      .map((e) => FeedbackCategory.fromJson(e as Map<String, dynamic>))
      .toList(),
  payload: json['payload'] as List<dynamic>,
);

Map<String, dynamic> _$FeedbackCategoriesResponseToJson(
  FeedbackCategoriesResponse instance,
) => <String, dynamic>{'data': instance.data, 'payload': instance.payload};
