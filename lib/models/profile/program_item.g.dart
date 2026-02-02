// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'program_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProgramItem _$ProgramItemFromJson(Map<String, dynamic> json) => ProgramItem(
  id: (json['id'] as num).toInt(),
  parentId: (json['parent_id'] as num?)?.toInt(),
  title: json['title'] as String?,
  slug: json['slug'] as String?,
  caption: json['caption'] as String?,
  description: json['description'] as String?,
  price: (json['price'] as num?)?.toInt(),
  priceTo: (json['price_to'] as num?)?.toInt(),
  position: (json['position'] as num?)?.toInt(),
  active: (json['active'] as num?)?.toInt(),
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
  images: (json['images'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$ProgramItemToJson(ProgramItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'parent_id': instance.parentId,
      'title': instance.title,
      'slug': instance.slug,
      'caption': instance.caption,
      'description': instance.description,
      'price': instance.price,
      'price_to': instance.priceTo,
      'position': instance.position,
      'active': instance.active,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'images': instance.images,
    };

ProgramsResponse _$ProgramsResponseFromJson(Map<String, dynamic> json) =>
    ProgramsResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => ProgramItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: Pagination.fromJson(
        json['pagination'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$ProgramsResponseToJson(ProgramsResponse instance) =>
    <String, dynamic>{'data': instance.data, 'pagination': instance.pagination};
