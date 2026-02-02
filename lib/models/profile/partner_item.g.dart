// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'partner_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PartnerItem _$PartnerItemFromJson(Map<String, dynamic> json) => PartnerItem(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String?,
  url: json['url'] as String?,
  position: (json['position'] as num).toInt(),
  active: (json['active'] as num).toInt(),
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
  images: (json['images'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$PartnerItemToJson(PartnerItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'url': instance.url,
      'position': instance.position,
      'active': instance.active,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'images': instance.images,
    };

PartnersResponse _$PartnersResponseFromJson(Map<String, dynamic> json) =>
    PartnersResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => PartnerItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PartnersResponseToJson(PartnersResponse instance) =>
    <String, dynamic>{'data': instance.data};
