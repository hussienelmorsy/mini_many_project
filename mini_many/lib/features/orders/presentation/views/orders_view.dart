import 'package:flutter/material.dart';
import 'package:mini_many/core/responsive/app_breakpoints.dart';
import 'package:mini_many/core/theme/app_colors.dart';
import 'package:mini_many/core/theme/app_spacing.dart';
import 'package:mini_many/core/widgets/animated_reveal.dart';
import 'package:mini_many/generated/l10n.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({required this.onExploreMenu, super.key});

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
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AnimatedReveal(
                child: Text(
                  strings.ordersTitle,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              const SizedBox(height: AppSpacing.section),
              AnimatedReveal(
                delay: const Duration(milliseconds: 80),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.xxl),
                    child: Column(
                      children: [
                        Container(
                          width: 96,
                          height: 96,
                          decoration: const BoxDecoration(
                            color: AppColors.cream,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.receipt_long_outlined,
                            size: 42,
                            color: AppColors.darkGreen,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        Text(
                          strings.ordersEmptyTitle,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          strings.ordersEmptySubtitle,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        ElevatedButton(
                          onPressed: onExploreMenu,
                          child: Text(strings.exploreMenu),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
