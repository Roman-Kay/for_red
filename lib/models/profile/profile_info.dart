import 'package:json_annotation/json_annotation.dart';

part 'profile_info.g.dart';

@JsonSerializable()
class LastAchievement {
  @JsonKey()
  final Map<String, dynamic>? data;

  LastAchievement({this.data});

  factory LastAchievement.fromJson(Map<String, dynamic> json) => _$LastAchievementFromJson(json);
  Map<String, dynamic> toJson() => _$LastAchievementToJson(this);
}

@JsonSerializable()
class ProfileInfo {
  @JsonKey(fromJson: _idFromJson)
  final int id;

  @JsonKey()
  final String? name;

  @JsonKey(name: 'last_name')
  final String? lastName;

  @JsonKey()
  final String? telephone;

  @JsonKey()
  final String? email;

  @JsonKey(name: 'total_donations')
  final dynamic totalDonations;

  @JsonKey(name: 'collections_count', fromJson: _collectionsCountFromJson)
  final int collectionsCount;

  @JsonKey(name: 'last_achievement')
  final LastAchievement? lastAchievement;

  ProfileInfo({
    required this.id,
    this.name,
    this.lastName,
    this.telephone,
    this.email,
    required this.totalDonations,
    required this.collectionsCount,
    this.lastAchievement,
  });

  factory ProfileInfo.fromJson(Map<String, dynamic> json) => _$ProfileInfoFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileInfoToJson(this);

  static int _idFromJson(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return 0;
  }

  static int _totalDonationsFromJson(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return 0;
  }

  static int _collectionsCountFromJson(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return 0;
  }
}

@JsonSerializable(createFactory: false)
class ProfileInfoResponse {
  @JsonKey()
  final int? code;

  @JsonKey()
  final ProfileInfo? data;

  ProfileInfoResponse({this.code, this.data});

  factory ProfileInfoResponse.fromJson(Map<String, dynamic> json) {
    // Если есть data (даже без code) - это обернутый ответ
    if (json.containsKey('data')) {
      final dataValue = json['data'];
      if (dataValue is Map<String, dynamic>) {
        return ProfileInfoResponse(code: json['code'] as int? ?? 200, data: ProfileInfo.fromJson(dataValue));
      }
    }
    // Если есть code и data - это обернутый ответ с code
    if (json.containsKey('code') && json.containsKey('data')) {
      return ProfileInfoResponse(code: json['code'] as int?, data: ProfileInfo.fromJson(json['data'] as Map<String, dynamic>));
    }
    // Если нет - это прямой объект профиля
    return ProfileInfoResponse(code: 200, data: ProfileInfo.fromJson(json));
  }

  Map<String, dynamic> toJson() {
    if (code != null && data != null) {
      return {'code': code, 'data': data!.toJson()};
    }
    return data?.toJson() ?? {};
  }
}
