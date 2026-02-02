import 'package:json_annotation/json_annotation.dart';
import 'fundraising_item.dart';
part 'fundraising_item_response.g.dart';

@JsonSerializable()
class FundraisingItemResponse {
  @JsonKey()
  final FundraisingItem data;

  FundraisingItemResponse({required this.data});

  factory FundraisingItemResponse.fromJson(Map<String, dynamic> json) => _$FundraisingItemResponseFromJson(json);
  Map<String, dynamic> toJson() => _$FundraisingItemResponseToJson(this);
}

