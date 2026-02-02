import 'package:json_annotation/json_annotation.dart';

part 'feedback_category.g.dart';

@JsonSerializable()
class FeedbackCategory {
  @JsonKey()
  final String value;

  @JsonKey()
  final String title;

  FeedbackCategory({
    required this.value,
    required this.title,
  });

  factory FeedbackCategory.fromJson(Map<String, dynamic> json) => _$FeedbackCategoryFromJson(json);
  Map<String, dynamic> toJson() => _$FeedbackCategoryToJson(this);
}

@JsonSerializable()
class FeedbackCategoriesResponse {
  @JsonKey()
  final List<FeedbackCategory> data;

  @JsonKey()
  final List<dynamic> payload;

  FeedbackCategoriesResponse({
    required this.data,
    required this.payload,
  });

  factory FeedbackCategoriesResponse.fromJson(Map<String, dynamic> json) => _$FeedbackCategoriesResponseFromJson(json);
  Map<String, dynamic> toJson() => _$FeedbackCategoriesResponseToJson(this);
}

