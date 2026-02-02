// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonationItem _$DonationItemFromJson(Map<String, dynamic> json) => DonationItem(
  id: (json['id'] as num).toInt(),
  collectionId: (json['collection_id'] as num?)?.toInt(),
  title: json['collection_title'] as String?,
  amount: (json['amount'] as num).toInt(),
  createdAt: json['created_at'] as String,
  image: json['collection_image'] as String?,
);

Map<String, dynamic> _$DonationItemToJson(DonationItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'collection_id': instance.collectionId,
      'amount': instance.amount,
      'created_at': instance.createdAt,
      'collection_image': instance.image,
      'collection_title': instance.title,
    };

DonationsResponse _$DonationsResponseFromJson(Map<String, dynamic> json) =>
    DonationsResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => DonationItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: Pagination.fromJson(
        json['pagination'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$DonationsResponseToJson(DonationsResponse instance) =>
    <String, dynamic>{'data': instance.data, 'pagination': instance.pagination};
