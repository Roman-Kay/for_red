import 'package:json_annotation/json_annotation.dart';
import 'package:bf_azim/models/foundraising/fundraising_response.dart';

part 'program_item.g.dart';

@JsonSerializable()
class ProgramItem {
  @JsonKey()
  final int id;

  @JsonKey(name: 'parent_id')
  final int? parentId;

  @JsonKey()
  final String? title;

  @JsonKey()
  final String? slug;

  @JsonKey()
  final String? caption;

  @JsonKey()
  final String? description;

  @JsonKey()
  final int? price;

  @JsonKey(name: 'price_to')
  final int? priceTo;

  @JsonKey()
  final int? position;

  @JsonKey()
  final int? active;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  @JsonKey()
  final List<String> images;

  ProgramItem({
    required this.id,
    this.parentId,
    this.title,
    this.slug,
    this.caption,
    this.description,
    this.price,
    this.priceTo,
    this.position,
    this.active,
    required this.createdAt,
    required this.updatedAt,
    required this.images,
  });

  factory ProgramItem.fromJson(Map<String, dynamic> json) => _$ProgramItemFromJson(json);
  Map<String, dynamic> toJson() => _$ProgramItemToJson(this);
}

@JsonSerializable()
class ProgramsResponse {
  @JsonKey()
  final List<ProgramItem> data;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final List<dynamic>? payload;

  @JsonKey()
  final Pagination pagination;

  ProgramsResponse({required this.data, this.payload, required this.pagination});

  factory ProgramsResponse.fromJson(Map<String, dynamic> json) => _$ProgramsResponseFromJson(json);
  Map<String, dynamic> toJson() => _$ProgramsResponseToJson(this);
}
