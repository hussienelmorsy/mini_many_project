import 'package:flutter/material.dart';
import 'package:mini_many/core/theme/app_colors.dart';
import 'package:mini_many/core/theme/app_spacing.dart';
import 'package:mini_many/generated/l10n.dart';

class CatalogLoadingView extends StatelessWidget {
  const CatalogLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      children: [
        _Skeleton(height: 70, borderRadius: 22),
        const SizedBox(height: AppSpacing.lg),
        _Skeleton(height: 220, borderRadius: 28),
        const SizedBox(height: AppSpacing.xl),
        Row(
          children: List.generate(
            4,
            (index) => const Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.only(end: AppSpacing.sm),
                child: _Skeleton(height: 46, borderRadius: 16),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        const Row(
          children: [
            Expanded(child: _Skeleton(height: 250, borderRadius: 22)),
            SizedBox(width: AppSpacing.lg),
            Expanded(child: _Skeleton(height: 250, borderRadius: 22)),
          ],
        ),
      ],
    );
  }
}

class CatalogErrorView extends StatelessWidget {
  const CatalogErrorView({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return _CenteredFeedback(
      icon: Icons.wifi_off_rounded,
      title: S.of(context).loadErrorTitle,
      subtitle: S.of(context).loadErrorSubtitle,
      actionLabel: S.of(context).retry,
      onAction: onRetry,
    );
  }
}

class CatalogEmptyView extends StatelessWidget {
  const CatalogEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return _CenteredFeedback(
      icon: Icons.search_off_rounded,
      title: S.of(context).noResultsTitle,
      subtitle: S.of(context).noResultsSubtitle,
    );
  }
}

class _CenteredFeedback extends StatelessWidget {
  const _CenteredFeedback({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: const BoxDecoration(
                color: AppColors.cream,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.darkGreen, size: 38),
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (onAction != null && actionLabel != null) ...[
              const SizedBox(height: AppSpacing.xl),
              ElevatedButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton({required this.height, required this.borderRadius});

  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.35, end: 0.8),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return Container(
          height: height,
          decoration: BoxDecoration(
            color: AppColors.surfaceMuted.withValues(alpha: value),
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        );
      },
    );
  }
}
