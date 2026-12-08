import 'package:equatable/equatable.dart';
import 'package:mini_many/core/domain/value_objects/localized_text.dart';

class Product extends Equatable {
  const Product({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.description,
    required this.price,
    required this.artworkKey,
    this.imageUrl,
    this.imageAsset,
    this.isFeatured = false,
  });

  final String id;
  final String categoryId;
  final LocalizedText name;
  final LocalizedText description;
  final double price;
  final String artworkKey;
  final String? imageUrl;
  final String? imageAsset;
  final bool isFeatured;

  @override
  List<Object?> get props => [
    id,
    categoryId,
    name,
    description,
    price,
    artworkKey,
    imageUrl,
    imageAsset,
    isFeatured,
  ];
}
