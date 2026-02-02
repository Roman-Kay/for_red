import 'package:json_annotation/json_annotation.dart';
import 'package:bf_azim/models/foundraising/fundraising_item.dart';

part 'partner_item.g.dart';

@JsonSerializable()
class PartnerItem {
  @JsonKey()
  final int id;

  @JsonKey()
  final String? title;

  @JsonKey()
  final String? url;

  @JsonKey()
  final int position;

  @JsonKey()
  final int active;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  @JsonKey()
  final List<String> images;

  PartnerItem({
    required this.id,
    this.title,
    this.url,
    required this.position,
    required this.active,
    required this.createdAt,
    required this.updatedAt,
    required this.images,
  });

  factory PartnerItem.fromJson(Map<String, dynamic> json) => _$PartnerItemFromJson(json);
  Map<String, dynamic> toJson() => _$PartnerItemToJson(this);
}

@JsonSerializable()
class PartnersResponse {
  @JsonKey()
  final List<PartnerItem> data;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final List<dynamic>? payload;

  PartnersResponse({required this.data, this.payload});

  factory PartnersResponse.fromJson(Map<String, dynamic> json) => _$PartnersResponseFromJson(json);
  Map<String, dynamic> toJson() => _$PartnersResponseToJson(this);
}
