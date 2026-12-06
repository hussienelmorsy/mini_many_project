import 'package:flutter/material.dart';
import 'package:mini_many/core/responsive/app_breakpoints.dart';
import 'package:mini_many/core/theme/app_spacing.dart';

import '../../domain/entities/product.dart';
import 'product_card.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({
    required this.products,
    required this.favoriteProductIds,
    required this.onFavorite,
    required this.onAdd,
    required this.onOpen,
    super.key,
  });

  final List<Product> products;
  final Set<String> favoriteProductIds;
  final ValueChanged<Product> onFavorite;
  final ValueChanged<Product> onAdd;
  final ValueChanged<Product> onOpen;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = AppBreakpoints.gridColumnsFor(constraints.maxWidth);
        final itemWidth =
            (constraints.maxWidth - (columns - 1) * AppSpacing.lg) / columns;
        final childAspectRatio = itemWidth < 190 ? 0.63 : 0.72;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: AppSpacing.lg,
            mainAxisSpacing: AppSpacing.lg,
            childAspectRatio: childAspectRatio,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCard(
              product: product,
              isFavorite: favoriteProductIds.contains(product.id),
              onFavorite: () => onFavorite(product),
              onAdd: () => onAdd(product),
              onOpen: () => onOpen(product),
            );
          },
        );
      },
    );
  }
}
