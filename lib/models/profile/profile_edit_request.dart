import 'package:json_annotation/json_annotation.dart';

part 'profile_edit_request.g.dart';

@JsonSerializable()
class ProfileEditRequest {
  @JsonKey()
  final String? name;

  @JsonKey(name: 'last_name')
  final String? lastName;

  @JsonKey()
  final String? email;

  @JsonKey()
  final String? birthday;

  @JsonKey()
  final String? address;

  ProfileEditRequest({this.name, this.lastName, this.email, this.birthday, this.address});

  factory ProfileEditRequest.fromJson(Map<String, dynamic> json) => _$ProfileEditRequestFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileEditRequestToJson(this);
}

@JsonSerializable()
class ProfileEditResponse {
  @JsonKey()
  final int code;

  @JsonKey()
  final String message;

  @JsonKey()
  final Map<String, dynamic>? data;

  ProfileEditResponse({required this.code, required this.message, this.data});

  factory ProfileEditResponse.fromJson(Map<String, dynamic> json) => _$ProfileEditResponseFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileEditResponseToJson(this);
}
