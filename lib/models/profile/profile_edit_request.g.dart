// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_edit_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileEditRequest _$ProfileEditRequestFromJson(Map<String, dynamic> json) =>
    ProfileEditRequest(
      name: json['name'] as String?,
      lastName: json['last_name'] as String?,
      email: json['email'] as String?,
      birthday: json['birthday'] as String?,
      address: json['address'] as String?,
    );

Map<String, dynamic> _$ProfileEditRequestToJson(ProfileEditRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'last_name': instance.lastName,
      'email': instance.email,
      'birthday': instance.birthday,
      'address': instance.address,
    };

ProfileEditResponse _$ProfileEditResponseFromJson(Map<String, dynamic> json) =>
    ProfileEditResponse(
      code: (json['code'] as num).toInt(),
      message: json['message'] as String,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ProfileEditResponseToJson(
  ProfileEditResponse instance,
) => <String, dynamic>{
  'code': instance.code,
  'message': instance.message,
  'data': instance.data,
};
