import 'package:json_annotation/json_annotation.dart';
part 'fundraising_item.g.dart';

@JsonSerializable()
class FundraisingImage {
  @JsonKey()
  final int id;

  @JsonKey(name: 'item_id')
  final int itemId;

  @JsonKey(name: 'item_type')
  final String itemType;

  @JsonKey()
  final String filename;

  @JsonKey()
  final int position;

  FundraisingImage({required this.id, required this.itemId, required this.itemType, required this.filename, required this.position});

  factory FundraisingImage.fromJson(Map<String, dynamic> json) => _$FundraisingImageFromJson(json);
  Map<String, dynamic> toJson() => _$FundraisingImageToJson(this);
}

@JsonSerializable()
class FundraisingItem {
  @JsonKey()
  final int id;

  @JsonKey(name: 'category_id')
  final int? categoryId;

  @JsonKey()
  final String title;

  @JsonKey()
  final String? slug;

  @JsonKey(name: 'is_favorite')
  final bool? isFavorite;

  @JsonKey()
  final String? article;

  @JsonKey()
  final int? price;

  @JsonKey()
  final String? description;

  @JsonKey(name: 'short_description')
  final String? shortDescription;

  @JsonKey()
  final int position;

  @JsonKey()
  final int views;

  @JsonKey(name: 'collected_amount')
  final int? collectedAmount;

  @JsonKey(name: 'donors_count')
  final int? donorsCount;

  @JsonKey()
  final int active;

  @JsonKey()
  final String? path;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  @JsonKey()
  final List<String> images;

  @JsonKey(name: 'share_url')
  final String? shareUrl;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool love;

  FundraisingItem({
    required this.id,
    this.categoryId,
    required this.title,
    this.slug,
    this.isFavorite,
    this.article,
    this.donorsCount,
    this.collectedAmount,
    this.price,
    this.description,
    this.shortDescription,
    required this.position,
    required this.views,
    required this.active,
    this.path,
    required this.createdAt,
    required this.updatedAt,
    required this.images,
    this.shareUrl,
    this.love = false,
  });

  factory FundraisingItem.fromJson(Map<String, dynamic> json) => _$FundraisingItemFromJson(json);
  Map<String, dynamic> toJson() => _$FundraisingItemToJson(this);
}

extension FundraisingItemCopy on FundraisingItem {
  FundraisingItem copyWith({
    int? id,
    int? categoryId,
    String? title,
    String? slug,
    String? article,
    int? price,
    String? description,
    String? shortDescription,
    int? position,
    int? views,
    int? active,
    String? path,
    String? createdAt,
    String? updatedAt,
    List<String>? images,
    String? shareUrl,
    bool? love,
    bool? isFavorite,
    int? collectedAmount,
    int? donorsCount,
  }) {
    return FundraisingItem(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      slug: slug ?? this.slug,
      article: article ?? this.article,
      price: price ?? this.price,
      description: description ?? this.description,
      shortDescription: shortDescription ?? this.shortDescription,
      position: position ?? this.position,
      views: views ?? this.views,
      active: active ?? this.active,
      path: path ?? this.path,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      images: images ?? this.images,
      shareUrl: shareUrl ?? this.shareUrl,
      love: love ?? this.love,
      isFavorite: isFavorite ?? this.isFavorite,
      collectedAmount: collectedAmount ?? this.collectedAmount,
      donorsCount: donorsCount ?? this.donorsCount,
    );
  }
}
