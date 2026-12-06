import 'package:mini_many/core/domain/value_objects/localized_text.dart';

import '../../domain/entities/product_category.dart';

class ProductCategoryModel {
  const ProductCategoryModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.artworkKey,
  });

  factory ProductCategoryModel.fromJson(Map<String, Object?> json) {
    return ProductCategoryModel(
      id: json['id']! as String,
      nameAr: json['name_ar']! as String,
      nameEn: json['name_en']! as String,
      artworkKey: json['artwork_key']! as String,
    );
  }

  final String id;
  final String nameAr;
  final String nameEn;
  final String artworkKey;

  ProductCategory toEntity() {
    return ProductCategory(
      id: id,
      name: LocalizedText(ar: nameAr, en: nameEn),
      artworkKey: artworkKey,
    );
  }
}
