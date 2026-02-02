// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LastAchievement _$LastAchievementFromJson(Map<String, dynamic> json) =>
    LastAchievement(data: json['data'] as Map<String, dynamic>?);

Map<String, dynamic> _$LastAchievementToJson(LastAchievement instance) =>
    <String, dynamic>{'data': instance.data};

ProfileInfo _$ProfileInfoFromJson(Map<String, dynamic> json) => ProfileInfo(
  id: ProfileInfo._idFromJson(json['id']),
  name: json['name'] as String?,
  lastName: json['last_name'] as String?,
  telephone: json['telephone'] as String?,
  email: json['email'] as String?,
  totalDonations: json['total_donations'],
  collectionsCount: ProfileInfo._collectionsCountFromJson(
    json['collections_count'],
  ),
  lastAchievement: json['last_achievement'] == null
      ? null
      : LastAchievement.fromJson(
          json['last_achievement'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$ProfileInfoToJson(ProfileInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'last_name': instance.lastName,
      'telephone': instance.telephone,
      'email': instance.email,
      'total_donations': instance.totalDonations,
      'collections_count': instance.collectionsCount,
      'last_achievement': instance.lastAchievement,
    };

Map<String, dynamic> _$ProfileInfoResponseToJson(
  ProfileInfoResponse instance,
) => <String, dynamic>{'code': instance.code, 'data': instance.data};
