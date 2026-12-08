import 'package:mini_many/core/domain/value_objects/localized_text.dart';

import '../../domain/entities/product.dart';

class ProductModel {
  const ProductModel({
    required this.id,
    required this.categoryId,
    required this.nameAr,
    required this.nameEn,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.price,
    required this.artworkKey,
    required this.isFeatured,
    this.imageUrl,
    this.imageAsset,
  });

  factory ProductModel.fromJson(Map<String, Object?> json) {
    return ProductModel(
      id: json['id']! as String,
      categoryId: json['category_id']! as String,
      nameAr: json['name_ar']! as String,
      nameEn: json['name_en']! as String,
      descriptionAr: json['description_ar']! as String,
      descriptionEn: json['description_en']! as String,
      price: (json['price']! as num).toDouble(),
      artworkKey: json['artwork_key']! as String,
      imageUrl: json['image_url'] as String?,
      imageAsset: json['image_asset'] as String?,
      isFeatured: json['is_featured'] as bool? ?? false,
    );
  }

  final String id;
  final String categoryId;
  final String nameAr;
  final String nameEn;
  final String descriptionAr;
  final String descriptionEn;
  final double price;
  final String artworkKey;
  final String? imageUrl;
  final String? imageAsset;
  final bool isFeatured;

  Product toEntity() {
    return Product(
      id: id,
      categoryId: categoryId,
      name: LocalizedText(ar: nameAr, en: nameEn),
      description: LocalizedText(ar: descriptionAr, en: descriptionEn),
      price: price,
      artworkKey: artworkKey,
      imageUrl: imageUrl,
      imageAsset: imageAsset,
      isFeatured: isFeatured,
    );
  }
}
