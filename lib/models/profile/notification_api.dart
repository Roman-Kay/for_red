import 'package:json_annotation/json_annotation.dart';
import 'package:bf_azim/models/foundraising/fundraising_response.dart';
part 'notification_api.g.dart';

@JsonSerializable()
class NotificationApiItem {
  @JsonKey()
  final int id;

  @JsonKey()
  final String title;

  @JsonKey()
  final String? description;

  @JsonKey(name: 'read_at')
  final String? readAt;

  @JsonKey(name: 'created_at')
  final String createdAt;

  NotificationApiItem({required this.id, required this.title, required this.description, this.readAt, required this.createdAt});

  factory NotificationApiItem.fromJson(Map<String, dynamic> json) => _$NotificationApiItemFromJson(json);
  Map<String, dynamic> toJson() => _$NotificationApiItemToJson(this);
}

@JsonSerializable()
class NotificationData {
  @JsonKey()
  final List<NotificationApiItem> notifications;

  @JsonKey()
  final Pagination pagination;

  NotificationData({required this.notifications, required this.pagination});

  factory NotificationData.fromJson(Map<String, dynamic> json) => _$NotificationDataFromJson(json);
  Map<String, dynamic> toJson() => _$NotificationDataToJson(this);
}

@JsonSerializable(createFactory: false)
class NotificationResponse {
  @JsonKey()
  final int code;

  @JsonKey()
  final NotificationData data;

  NotificationResponse({required this.code, required this.data});

  factory NotificationResponse.fromJson(Map<String, dynamic> json) {
    // Если есть code и data - это обернутый ответ
    if (json.containsKey('code') && json.containsKey('data')) {
      return NotificationResponse(code: json['code'] as int, data: NotificationData.fromJson(json['data'] as Map<String, dynamic>));
    }
    // Если нет code, но есть data напрямую
    if (json.containsKey('data') && json['data'] is Map<String, dynamic>) {
      return NotificationResponse(code: 200, data: NotificationData.fromJson(json['data'] as Map<String, dynamic>));
    }
    // Если структура без обертки (прямо notifications и pagination)
    return NotificationResponse(code: 200, data: NotificationData.fromJson(json));
  }

  Map<String, dynamic> toJson() {
    return {'code': code, 'data': data.toJson()};
  }
}
