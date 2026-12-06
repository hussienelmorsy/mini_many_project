import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_many/core/responsive/app_breakpoints.dart';
import 'package:mini_many/core/theme/app_colors.dart';
import 'package:mini_many/core/theme/app_motion.dart';
import 'package:mini_many/core/theme/app_spacing.dart';
import 'package:mini_many/core/widgets/brand_logo.dart';
import 'package:mini_many/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:mini_many/features/cart/presentation/widgets/cart_sheet.dart';
import 'package:mini_many/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:mini_many/features/catalog/domain/usecases/get_catalog.dart';
import 'package:mini_many/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:mini_many/features/catalog/presentation/views/menu_view.dart';
import 'package:mini_many/features/home/presentation/cubit/home_navigation_cubit.dart';
import 'package:mini_many/features/home/presentation/views/home_dashboard_view.dart';
import 'package:mini_many/features/orders/presentation/views/orders_view.dart';
import 'package:mini_many/features/profile/presentation/views/profile_view.dart';
import 'package:mini_many/generated/l10n.dart';

/// Composition point for the authenticated customer area.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => CatalogBloc(
            getCatalog: GetCatalog(context.read<CatalogRepository>()),
          )..add(const CatalogRequested()),
        ),
        BlocProvider(create: (_) => CartBloc()),
        BlocProvider(create: (_) => HomeNavigationCubit()),
      ],
      child: const _HomeShell(),
    );
  }
}

class _HomeShell extends StatelessWidget {
  const _HomeShell();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeNavigationCubit, int>(
      builder: (context, selectedIndex) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final expanded = constraints.maxWidth >= AppBreakpoints.expanded;
            return Scaffold(
              body: SafeArea(
                child: Row(
                  children: [
                    if (expanded)
                      _AppNavigationRail(
                        selectedIndex: selectedIndex,
                        extended: constraints.maxWidth >= 1220,
                      ),
                    Expanded(
                      child: Column(
                        children: [
                          _AppHeader(showLogo: !expanded),
                          Expanded(
                            child: AnimatedSwitcher(
                              duration: AppMotion.standard,
                              switchInCurve: AppMotion.emphasized,
                              switchOutCurve: Curves.easeIn,
                              transitionBuilder: (child, animation) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: SlideTransition(
                                    position: Tween<Offset>(
                                      begin: const Offset(0.025, 0.02),
                                      end: Offset.zero,
                                    ).animate(animation),
                                    child: child,
                                  ),
                                );
                              },
                              child: KeyedSubtree(
                                key: ValueKey(selectedIndex),
                                child: _viewFor(context, selectedIndex),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              bottomNavigationBar: expanded
                  ? null
                  : _AppNavigationBar(selectedIndex: selectedIndex),
            );
          },
        );
      },
    );
  }

  Widget _viewFor(BuildContext context, int index) {
    final navigation = context.read<HomeNavigationCubit>();
    return switch (index) {
      1 => const MenuView(),
      2 => OrdersView(onExploreMenu: () => navigation.selectDestination(1)),
      3 => const ProfileView(),
      _ => HomeDashboardView(
        onExploreMenu: () => navigation.selectDestination(1),
      ),
    };
  }
}

class _AppHeader extends StatelessWidget {
  const _AppHeader({required this.showLogo});

  final bool showLogo;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          if (showLogo) const BrandLogo(height: 48),
          if (!showLogo)
            Text(
              S.of(context).appTitle,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
          const Spacer(),
          if (!AppBreakpoints.isCompact(context))
            TextButton.icon(
              onPressed: () => _showComingSoon(context),
              icon: const Icon(Icons.location_on_outlined, size: 20),
              label: Text(S.of(context).chooseArea),
            ),
          const SizedBox(width: AppSpacing.sm),
          const _CartButton(),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(S.of(context).comingSoon)));
  }
}

class _CartButton extends StatelessWidget {
  const _CartButton();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<CartBloc, CartState, int>(
      selector: (state) => state.totalQuantity,
      builder: (context, quantity) {
        return Semantics(
          button: true,
          label: S.of(context).cartTitle,
          child: Material(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => showCartSheet(context),
              child: SizedBox.square(
                dimension: 48,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Center(child: Icon(Icons.shopping_bag_outlined)),
                    if (quantity > 0)
                      PositionedDirectional(
                        top: 3,
                        end: 3,
                        child: AnimatedSwitcher(
                          duration: AppMotion.fast,
                          transitionBuilder: (child, animation) =>
                              ScaleTransition(scale: animation, child: child),
                          child: Container(
                            key: ValueKey(quantity),
                            constraints: const BoxConstraints(
                              minWidth: 19,
                              minHeight: 19,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: const BoxDecoration(
                              color: AppColors.secondary,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '$quantity',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AppNavigationBar extends StatelessWidget {
  const _AppNavigationBar({required this.selectedIndex});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: context
          .read<HomeNavigationCubit>()
          .selectDestination,
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.home_outlined),
          selectedIcon: const Icon(Icons.home_rounded),
          label: strings.navHome,
        ),
        NavigationDestination(
          icon: const Icon(Icons.restaurant_menu_outlined),
          selectedIcon: const Icon(Icons.restaurant_menu_rounded),
          label: strings.navMenu,
        ),
        NavigationDestination(
          icon: const Icon(Icons.receipt_long_outlined),
          selectedIcon: const Icon(Icons.receipt_long_rounded),
          label: strings.navOrders,
        ),
        NavigationDestination(
          icon: const Icon(Icons.person_outline_rounded),
          selectedIcon: const Icon(Icons.person_rounded),
          label: strings.navProfile,
        ),
      ],
    );
  }
}

class _AppNavigationRail extends StatelessWidget {
  const _AppNavigationRail({
    required this.selectedIndex,
    required this.extended,
  });

  final int selectedIndex;
  final bool extended;

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    return NavigationRail(
      extended: extended,
      minExtendedWidth: 220,
      selectedIndex: selectedIndex,
      labelType: extended ? null : NavigationRailLabelType.all,
      onDestinationSelected: context
          .read<HomeNavigationCubit>()
          .selectDestination,
      leading: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.xl),
        child: BrandLogo(height: extended ? 74 : 52),
      ),
      destinations: [
        NavigationRailDestination(
          icon: const Icon(Icons.home_outlined),
          selectedIcon: const Icon(Icons.home_rounded),
          label: Text(strings.navHome),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.restaurant_menu_outlined),
          selectedIcon: const Icon(Icons.restaurant_menu_rounded),
          label: Text(strings.navMenu),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.receipt_long_outlined),
          selectedIcon: const Icon(Icons.receipt_long_rounded),
          label: Text(strings.navOrders),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.person_outline_rounded),
          selectedIcon: const Icon(Icons.person_rounded),
          label: Text(strings.navProfile),
        ),
      ],
    );
  }
}
