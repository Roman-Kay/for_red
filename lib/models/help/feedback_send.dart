import 'package:json_annotation/json_annotation.dart';

part 'feedback_send.g.dart';

@JsonSerializable()
class FeedbackSendRequest {
  @JsonKey()
  final String type;

  @JsonKey()
  final String name;

  @JsonKey()
  final String telephone;

  @JsonKey()
  final String email;

  @JsonKey()
  final String message;

  FeedbackSendRequest({
    required this.type,
    required this.name,
    required this.telephone,
    required this.email,
    required this.message,
  });

  factory FeedbackSendRequest.fromJson(Map<String, dynamic> json) => _$FeedbackSendRequestFromJson(json);
  Map<String, dynamic> toJson() => _$FeedbackSendRequestToJson(this);
}

@JsonSerializable()
class FeedbackData {
  @JsonKey()
  final int id;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  FeedbackData({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FeedbackData.fromJson(Map<String, dynamic> json) => _$FeedbackDataFromJson(json);
  Map<String, dynamic> toJson() => _$FeedbackDataToJson(this);
}

@JsonSerializable()
class FeedbackSendResponse {
  @JsonKey()
  final int code;

  @JsonKey()
  final String message;

  @JsonKey()
  final FeedbackData feedback;

  FeedbackSendResponse({
    required this.code,
    required this.message,
    required this.feedback,
  });

  factory FeedbackSendResponse.fromJson(Map<String, dynamic> json) => _$FeedbackSendResponseFromJson(json);
  Map<String, dynamic> toJson() => _$FeedbackSendResponseToJson(this);
}

