import 'package:json_annotation/json_annotation.dart';

part 'send_code_response.g.dart';

@JsonSerializable()
class SendCodeResponse {
  @JsonKey()
  final int code;

  @JsonKey()
  final String message;

  @JsonKey(name: 'next_send_after')
  final int? nextSendAfter;

  @JsonKey(name: 'send_count_remain')
  final int? sendCountRemain;

  SendCodeResponse({required this.code, required this.message, this.nextSendAfter, this.sendCountRemain});

  factory SendCodeResponse.fromJson(Map<String, dynamic> json) => _$SendCodeResponseFromJson(json);
  Map<String, dynamic> toJson() => _$SendCodeResponseToJson(this);
}
