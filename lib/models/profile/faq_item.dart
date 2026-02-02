import 'package:json_annotation/json_annotation.dart';

part 'faq_item.g.dart';

@JsonSerializable()
class FaqItem {
  @JsonKey()
  final int id;

  @JsonKey()
  final String question;

  @JsonKey()
  final String answer;

  @JsonKey()
  final int position;

  @JsonKey()
  final int active;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  FaqItem({
    required this.id,
    required this.question,
    required this.answer,
    required this.position,
    required this.active,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FaqItem.fromJson(Map<String, dynamic> json) => _$FaqItemFromJson(json);
  Map<String, dynamic> toJson() => _$FaqItemToJson(this);
}

@JsonSerializable()
class FaqResponse {
  @JsonKey()
  final List<FaqItem> data;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final List<dynamic>? payload;

  FaqResponse({required this.data, this.payload});

  factory FaqResponse.fromJson(Map<String, dynamic> json) => _$FaqResponseFromJson(json);
  Map<String, dynamic> toJson() => _$FaqResponseToJson(this);
}
