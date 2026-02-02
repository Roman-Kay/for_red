// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fundraising_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FundraisingImage _$FundraisingImageFromJson(Map<String, dynamic> json) =>
    FundraisingImage(
      id: (json['id'] as num).toInt(),
      itemId: (json['item_id'] as num).toInt(),
      itemType: json['item_type'] as String,
      filename: json['filename'] as String,
      position: (json['position'] as num).toInt(),
    );

Map<String, dynamic> _$FundraisingImageToJson(FundraisingImage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'item_id': instance.itemId,
      'item_type': instance.itemType,
      'filename': instance.filename,
      'position': instance.position,
    };

FundraisingItem _$FundraisingItemFromJson(Map<String, dynamic> json) =>
    FundraisingItem(
      id: (json['id'] as num).toInt(),
      categoryId: (json['category_id'] as num?)?.toInt(),
      title: json['title'] as String,
      slug: json['slug'] as String?,
      isFavorite: json['is_favorite'] as bool?,
      article: json['article'] as String?,
      donorsCount: (json['donors_count'] as num?)?.toInt(),
      collectedAmount: (json['collected_amount'] as num?)?.toInt(),
      price: (json['price'] as num?)?.toInt(),
      description: json['description'] as String?,
      shortDescription: json['short_description'] as String?,
      position: (json['position'] as num).toInt(),
      views: (json['views'] as num).toInt(),
      active: (json['active'] as num).toInt(),
      path: json['path'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      images: (json['images'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      shareUrl: json['share_url'] as String?,
    );

Map<String, dynamic> _$FundraisingItemToJson(FundraisingItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_id': instance.categoryId,
      'title': instance.title,
      'slug': instance.slug,
      'is_favorite': instance.isFavorite,
      'article': instance.article,
      'price': instance.price,
      'description': instance.description,
      'short_description': instance.shortDescription,
      'position': instance.position,
      'views': instance.views,
      'collected_amount': instance.collectedAmount,
      'donors_count': instance.donorsCount,
      'active': instance.active,
      'path': instance.path,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'images': instance.images,
      'share_url': instance.shareUrl,
    };
