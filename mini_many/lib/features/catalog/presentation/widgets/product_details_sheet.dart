import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_many/core/theme/app_colors.dart';
import 'package:mini_many/core/theme/app_spacing.dart';
import 'package:mini_many/core/utils/currency_formatter.dart';
import 'package:mini_many/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:mini_many/generated/l10n.dart';

import '../../domain/entities/product.dart';
import 'product_artwork.dart';

Future<void> showProductDetailsSheet(BuildContext context, Product product) {
  final cartBloc = context.read<CartBloc>();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: 680),
    builder: (_) => BlocProvider.value(
      value: cartBloc,
      child: _ProductDetailsSheet(product: product),
    ),
  );
}

class _ProductDetailsSheet extends StatelessWidget {
  const _ProductDetailsSheet({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final languageCode = Localizations.localeOf(context).languageCode;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.sm,
        AppSpacing.xl,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 1.55,
            child: Hero(
              tag: 'product-${product.id}',
              child: ProductArtwork(product: product),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  product.name.resolve(languageCode),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              Text(
                formatKwd(product.price, languageCode),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.darkGreen,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            product.description.resolve(languageCode),
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: AppSpacing.xxl),
          ElevatedButton.icon(
            onPressed: () {
              context.read<CartBloc>().add(CartProductAdded(product));
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.shopping_bag_outlined),
            label: Text(S.of(context).addToCart),
          ),
        ],
      ),
    );
  }
}
