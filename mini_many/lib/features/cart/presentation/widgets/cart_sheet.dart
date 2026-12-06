import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_many/core/theme/app_colors.dart';
import 'package:mini_many/core/theme/app_motion.dart';
import 'package:mini_many/core/theme/app_spacing.dart';
import 'package:mini_many/core/utils/currency_formatter.dart';
import 'package:mini_many/features/catalog/presentation/widgets/product_artwork.dart';
import 'package:mini_many/generated/l10n.dart';

import '../../domain/entities/cart_line.dart';
import '../bloc/cart_bloc.dart';

Future<void> showCartSheet(BuildContext context) {
  final cartBloc = context.read<CartBloc>();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: 720),
    builder: (_) => BlocProvider.value(
      value: cartBloc,
      child: const FractionallySizedBox(
        heightFactor: 0.88,
        child: _CartSheet(),
      ),
    ),
  );
}

class _CartSheet extends StatelessWidget {
  const _CartSheet();

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final languageCode = Localizations.localeOf(context).languageCode;
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.sm,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: AnimatedSwitcher(
            duration: AppMotion.standard,
            child: state.isEmpty
                ? _EmptyCart(key: const ValueKey('empty-cart'))
                : Column(
                    key: const ValueKey('cart-content'),
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        strings.cartTitle,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Expanded(
                        child: ListView.separated(
                          itemCount: state.lines.length,
                          separatorBuilder: (context, index) =>
                              const Divider(height: AppSpacing.xxl),
                          itemBuilder: (context, index) {
                            final line = state.lines[index];
                            return _CartLineTile(
                              line: line,
                              languageCode: languageCode,
                            );
                          },
                        ),
                      ),
                      const Divider(height: AppSpacing.xxl),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            strings.subtotal,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            formatKwd(state.subtotal, languageCode),
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: AppColors.darkGreen,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(strings.comingSoon)),
                          );
                        },
                        child: Text(strings.checkout),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: const BoxDecoration(
                color: AppColors.cream,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                size: 42,
                color: AppColors.darkGreen,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(
              S.of(context).emptyCartTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              S.of(context).emptyCartSubtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _CartLineTile extends StatelessWidget {
  const _CartLineTile({required this.line, required this.languageCode});

  final CartLine line;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox.square(
          dimension: 76,
          child: ProductArtwork(product: line.product),
        ),
        const SizedBox(width: AppSpacing.lg),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                line.product.name.resolve(languageCode),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                formatKwd(line.subtotal, languageCode),
                style: const TextStyle(
                  color: AppColors.darkGreen,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        _QuantityControl(line: line),
      ],
    );
  }
}

class _QuantityControl extends StatelessWidget {
  const _QuantityControl({required this.line});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () => context.read<CartBloc>().add(
              CartProductDecremented(line.product.id),
            ),
            icon: Icon(
              line.quantity == 1 ? Icons.delete_outline : Icons.remove,
              size: 18,
            ),
            style: IconButton.styleFrom(backgroundColor: Colors.transparent),
          ),
          AnimatedSwitcher(
            duration: AppMotion.fast,
            child: Text(
              '${line.quantity}',
              key: ValueKey(line.quantity),
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          IconButton(
            onPressed: () => context.read<CartBloc>().add(
              CartProductIncremented(line.product.id),
            ),
            icon: const Icon(Icons.add, size: 18),
            style: IconButton.styleFrom(backgroundColor: Colors.transparent),
          ),
        ],
      ),
    );
  }
}
