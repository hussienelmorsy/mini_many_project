import 'package:equatable/equatable.dart';

import 'product.dart';
import 'product_category.dart';

class CatalogSnapshot extends Equatable {
  const CatalogSnapshot({required this.categories, required this.products});

  final List<ProductCategory> categories;
  final List<Product> products;

  @override
  List<Object> get props => [categories, products];
}
