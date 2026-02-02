import 'package:json_annotation/json_annotation.dart';
import 'package:bf_azim/models/foundraising/fundraising_response.dart';

part 'donation.g.dart';

@JsonSerializable()
class DonationItem {
  @JsonKey()
  final int id;

  @JsonKey(name: 'collection_id')
  final int? collectionId;

  @JsonKey()
  final int amount;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'collection_image')
  final String? image;

  @JsonKey(name: 'collection_title')
  final String? title;

  DonationItem({required this.id, this.collectionId, this.title, required this.amount, required this.createdAt, this.image});

  factory DonationItem.fromJson(Map<String, dynamic> json) => _$DonationItemFromJson(json);
  Map<String, dynamic> toJson() => _$DonationItemToJson(this);
}

@JsonSerializable()
class DonationsResponse {
  @JsonKey()
  final List<DonationItem> data;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final List<dynamic>? payload;

  @JsonKey()
  final Pagination pagination;

  DonationsResponse({required this.data, this.payload, required this.pagination});

  factory DonationsResponse.fromJson(Map<String, dynamic> json) => _$DonationsResponseFromJson(json);
  Map<String, dynamic> toJson() => _$DonationsResponseToJson(this);
}
