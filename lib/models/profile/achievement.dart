import 'package:json_annotation/json_annotation.dart';
part 'achievement.g.dart';

@JsonSerializable()
class AchievementItem {
  @JsonKey()
  final int id;

  @JsonKey()
  final String title;

  @JsonKey()
  final String description;

  @JsonKey(name: 'image_url')
  final String imageUrl;

  @JsonKey(name: 'unlocked_at')
  final String? unlockedAt;

  AchievementItem({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.unlockedAt,
  });

  factory AchievementItem.fromJson(Map<String, dynamic> json) => _$AchievementItemFromJson(json);
  Map<String, dynamic> toJson() => _$AchievementItemToJson(this);
}

@JsonSerializable()
class AchievementResponse {
  @JsonKey()
  final List<AchievementItem> data;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final List<dynamic>? payload;

  AchievementResponse({
    required this.data,
    this.payload,
  });

  factory AchievementResponse.fromJson(Map<String, dynamic> json) => _$AchievementResponseFromJson(json);
  Map<String, dynamic> toJson() => _$AchievementResponseToJson(this);
}

