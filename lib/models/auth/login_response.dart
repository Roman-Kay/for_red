import 'package:json_annotation/json_annotation.dart';

part 'login_response.g.dart';

@JsonSerializable()
class LoginUser {
  @JsonKey()
  final int id;

  @JsonKey()
  final String telephone;

  @JsonKey(name: 'position_id')
  final int? positionId;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  LoginUser({required this.id, required this.telephone, this.positionId, this.createdAt, this.updatedAt});

  factory LoginUser.fromJson(Map<String, dynamic> json) => _$LoginUserFromJson(json);
  Map<String, dynamic> toJson() => _$LoginUserToJson(this);
}

@JsonSerializable()
class LoginPayload {
  @JsonKey()
  final LoginUser user;

  @JsonKey()
  final String token;

  LoginPayload({required this.user, required this.token});

  factory LoginPayload.fromJson(Map<String, dynamic> json) => _$LoginPayloadFromJson(json);
  Map<String, dynamic> toJson() => _$LoginPayloadToJson(this);
}

@JsonSerializable()
class LoginResponse {
  @JsonKey()
  final int code;

  @JsonKey()
  final String message;

  @JsonKey()
  final LoginPayload? payload;

  @JsonKey()
  final LoginUser? user;

  @JsonKey()
  final String? token;

  LoginResponse({required this.code, required this.message, this.payload, this.user, this.token});

  factory LoginResponse.fromJson(Map<String, dynamic> json) => _$LoginResponseFromJson(json);
  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}
