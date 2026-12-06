import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_many/core/responsive/app_breakpoints.dart';
import 'package:mini_many/core/theme/app_colors.dart';
import 'package:mini_many/core/theme/app_spacing.dart';
import 'package:mini_many/core/widgets/animated_reveal.dart';
import 'package:mini_many/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:mini_many/generated/l10n.dart';

import '../../domain/entities/product.dart';
import '../bloc/catalog_bloc.dart';
import '../widgets/catalog_feedback.dart';
import '../widgets/category_selector.dart';
import '../widgets/product_details_sheet.dart';
import '../widgets/product_grid.dart';

class MenuView extends StatelessWidget {
  const MenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogBloc, CatalogState>(
      builder: (context, state) {
        return switch (state.status) {
          CatalogStatus.initial ||
          CatalogStatus.loading => const CatalogLoadingView(),
          CatalogStatus.failure => CatalogErrorView(
            onRetry: () =>
                context.read<CatalogBloc>().add(const CatalogRequested()),
          ),
          CatalogStatus.success => _MenuContent(state: state),
        };
      },
    );
  }
}

class _MenuContent extends StatefulWidget {
  const _MenuContent({required this.state});

  final CatalogState state;

  @override
  State<_MenuContent> createState() => _MenuContentState();
}

class _MenuContentState extends State<_MenuContent> {
  late final TextEditingController _searchController;

  CatalogState get state => widget.state;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: state.searchQuery);
  }

  @override
  void didUpdateWidget(covariant _MenuContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (state.searchQuery != _searchController.text) {
      _searchController.value = TextEditingValue(
        text: state.searchQuery,
        selection: TextSelection.collapsed(offset: state.searchQuery.length),
      );
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final languageCode = Localizations.localeOf(context).languageCode;
    final products = state.filteredProducts(languageCode);
    final horizontalPadding = AppBreakpoints.isCompact(context)
        ? AppSpacing.lg
        : AppSpacing.xxl;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        AppSpacing.lg,
        horizontalPadding,
        AppSpacing.section,
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppBreakpoints.maxContentWidth,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AnimatedReveal(
                child: Text(
                  strings.menuTitle,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              AnimatedReveal(
                delay: const Duration(milliseconds: 60),
                child: Text(
                  strings.menuSubtitle,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              AnimatedReveal(
                delay: const Duration(milliseconds: 100),
                child: TextField(
                  controller: _searchController,
                  onChanged: (query) => context.read<CatalogBloc>().add(
                    CatalogSearchChanged(query),
                  ),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: strings.searchProducts,
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchController.text.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () {
                              _searchController.clear();
                              context.read<CatalogBloc>().add(
                                const CatalogSearchChanged(''),
                              );
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              CategorySelector(
                categories: state.categories,
                selectedCategoryId: state.selectedCategoryId,
                onSelected: (categoryId) => context.read<CatalogBloc>().add(
                  CatalogCategorySelected(categoryId),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              if (products.isEmpty)
                const SizedBox(height: 360, child: CatalogEmptyView())
              else
                ProductGrid(
                  products: products,
                  favoriteProductIds: state.favoriteProductIds,
                  onFavorite: (product) => context.read<CatalogBloc>().add(
                    CatalogFavoriteToggled(product.id),
                  ),
                  onAdd: (product) => _addToCart(context, product),
                  onOpen: (product) =>
                      showProductDetailsSheet(context, product),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _addToCart(BuildContext context, Product product) {
    context.read<CartBloc>().add(CartProductAdded(product));
  }
}
