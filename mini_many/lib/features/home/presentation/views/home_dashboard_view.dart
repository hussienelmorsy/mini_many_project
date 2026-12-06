import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_many/core/responsive/app_breakpoints.dart';
import 'package:mini_many/core/theme/app_colors.dart';
import 'package:mini_many/core/theme/app_spacing.dart';
import 'package:mini_many/core/widgets/animated_reveal.dart';
import 'package:mini_many/core/widgets/brand_logo.dart';
import 'package:mini_many/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:mini_many/features/catalog/domain/entities/product.dart';
import 'package:mini_many/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:mini_many/features/catalog/presentation/widgets/catalog_feedback.dart';
import 'package:mini_many/features/catalog/presentation/widgets/category_selector.dart';
import 'package:mini_many/features/catalog/presentation/widgets/product_details_sheet.dart';
import 'package:mini_many/features/catalog/presentation/widgets/product_grid.dart';
import 'package:mini_many/generated/l10n.dart';

class HomeDashboardView extends StatelessWidget {
  const HomeDashboardView({required this.onExploreMenu, super.key});

  final VoidCallback onExploreMenu;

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
          CatalogStatus.success => _DashboardContent(
            state: state,
            onExploreMenu: onExploreMenu,
          ),
        };
      },
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({required this.state, required this.onExploreMenu});

  final CatalogState state;
  final VoidCallback onExploreMenu;

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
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
                  strings.greetingTitle,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              AnimatedReveal(
                delay: const Duration(milliseconds: 70),
                child: Text(
                  strings.greetingSubtitle,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              AnimatedReveal(
                delay: const Duration(milliseconds: 110),
                child: const _DeliveryCard(),
              ),
              const SizedBox(height: AppSpacing.xl),
              AnimatedReveal(
                delay: const Duration(milliseconds: 160),
                child: _SignatureBanner(onExploreMenu: onExploreMenu),
              ),
              const SizedBox(height: AppSpacing.section),
              _SectionHeader(
                title: strings.categoriesTitle,
                actionLabel: strings.exploreMenu,
                onAction: onExploreMenu,
              ),
              const SizedBox(height: AppSpacing.lg),
              CategorySelector(
                categories: state.categories,
                selectedCategoryId: state.selectedCategoryId,
                onSelected: (categoryId) {
                  context.read<CatalogBloc>().add(
                    CatalogCategorySelected(categoryId),
                  );
                  onExploreMenu();
                },
              ),
              const SizedBox(height: AppSpacing.section),
              _SectionHeader(
                title: strings.popularTitle,
                subtitle: strings.popularSubtitle,
              ),
              const SizedBox(height: AppSpacing.lg),
              ProductGrid(
                products: state.featuredProducts,
                favoriteProductIds: state.favoriteProductIds,
                onFavorite: (product) => context.read<CatalogBloc>().add(
                  CatalogFavoriteToggled(product.id),
                ),
                onAdd: (product) => _addToCart(context, product),
                onOpen: (product) => showProductDetailsSheet(context, product),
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

class _DeliveryCard extends StatelessWidget {
  const _DeliveryCard();

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final compact = AppBreakpoints.isCompact(context);
    final locationIcon = Container(
      width: 52,
      height: 52,
      decoration: const BoxDecoration(
        color: AppColors.cream,
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.location_on_outlined, color: AppColors.darkGreen),
    );
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.deliveryQuestion,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          strings.deliveryHint,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
    final actions = Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        OutlinedButton.icon(
          onPressed: () => _showComingSoon(context),
          icon: const Icon(Icons.my_location_rounded, size: 18),
          label: Text(strings.currentLocation),
        ),
        ElevatedButton(
          onPressed: () => _showComingSoon(context),
          child: Text(strings.chooseArea),
        ),
      ],
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: compact
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: locationIcon,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  details,
                  const SizedBox(height: AppSpacing.lg),
                  actions,
                ],
              )
            : Row(
                children: [
                  locationIcon,
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(child: details),
                  const SizedBox(width: AppSpacing.lg),
                  actions,
                ],
              ),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(S.of(context).comingSoon)));
  }
}

class _SignatureBanner extends StatelessWidget {
  const _SignatureBanner({required this.onExploreMenu});

  final VoidCallback onExploreMenu;

  @override
  Widget build(BuildContext context) {
    final compact = AppBreakpoints.isCompact(context);
    final strings = S.of(context);
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          strings.signatureTitle,
          style: Theme.of(
            context,
          ).textTheme.headlineLarge?.copyWith(color: AppColors.textOnDark),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          strings.signatureSubtitle,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppColors.textOnDark.withValues(alpha: 0.78),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        ElevatedButton.icon(
          onPressed: onExploreMenu,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
          icon: const Icon(Icons.arrow_forward_rounded),
          label: Text(strings.exploreMenu),
        ),
      ],
    );
    final logo = Container(
      width: compact ? 150 : 190,
      height: compact ? 110 : 150,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(26),
      ),
      child: const BrandLogo(height: 120),
    );
    return Container(
      constraints: BoxConstraints(minHeight: compact ? 310 : 250),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [AppColors.darkGreen, AppColors.deepGreen],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 28,
            offset: Offset(0, 16),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          PositionedDirectional(
            top: -70,
            end: -40,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.14),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(compact ? AppSpacing.xl : AppSpacing.xxl),
            child: compact
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      copy,
                      const SizedBox(height: AppSpacing.xl),
                      Align(child: logo),
                    ],
                  )
                : Row(
                    children: [
                      Expanded(flex: 3, child: copy),
                      const SizedBox(width: AppSpacing.xxl),
                      Expanded(flex: 2, child: Center(child: logo)),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.headlineMedium),
              if (subtitle != null) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(subtitle!, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ],
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(onPressed: onAction, child: Text(actionLabel!)),
      ],
    );
  }
}
