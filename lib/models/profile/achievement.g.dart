// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AchievementItem _$AchievementItemFromJson(Map<String, dynamic> json) =>
    AchievementItem(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['image_url'] as String,
      unlockedAt: json['unlocked_at'] as String?,
    );

Map<String, dynamic> _$AchievementItemToJson(AchievementItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'image_url': instance.imageUrl,
      'unlocked_at': instance.unlockedAt,
    };

AchievementResponse _$AchievementResponseFromJson(Map<String, dynamic> json) =>
    AchievementResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => AchievementItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AchievementResponseToJson(
  AchievementResponse instance,
) => <String, dynamic>{'data': instance.data};
