// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginUser _$LoginUserFromJson(Map<String, dynamic> json) => LoginUser(
  id: (json['id'] as num).toInt(),
  telephone: json['telephone'] as String,
  positionId: (json['position_id'] as num?)?.toInt(),
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$LoginUserToJson(LoginUser instance) => <String, dynamic>{
  'id': instance.id,
  'telephone': instance.telephone,
  'position_id': instance.positionId,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};

LoginPayload _$LoginPayloadFromJson(Map<String, dynamic> json) => LoginPayload(
  user: LoginUser.fromJson(json['user'] as Map<String, dynamic>),
  token: json['token'] as String,
);

Map<String, dynamic> _$LoginPayloadToJson(LoginPayload instance) =>
    <String, dynamic>{'user': instance.user, 'token': instance.token};

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    LoginResponse(
      code: (json['code'] as num).toInt(),
      message: json['message'] as String,
      payload: json['payload'] == null
          ? null
          : LoginPayload.fromJson(json['payload'] as Map<String, dynamic>),
      user: json['user'] == null
          ? null
          : LoginUser.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String?,
    );

Map<String, dynamic> _$LoginResponseToJson(LoginResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'message': instance.message,
      'payload': instance.payload,
      'user': instance.user,
      'token': instance.token,
    };
