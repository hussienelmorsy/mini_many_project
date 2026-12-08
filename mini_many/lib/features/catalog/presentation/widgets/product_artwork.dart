import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/product.dart';

class ProductArtwork extends StatelessWidget {
  const ProductArtwork({
    required this.product,
    super.key,
    this.borderRadius = const BorderRadius.all(Radius.circular(18)),
  });

  final Product product;
  final BorderRadius borderRadius;

  Widget _buildImage() {
    if (product.imageAsset != null) {
      return Image.asset(
        product.imageAsset!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            _FallbackArtwork(artworkKey: product.artworkKey),
      );
    }
    if (product.imageUrl != null) {
      return Image.network(
        product.imageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            _FallbackArtwork(artworkKey: product.artworkKey),
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return _FallbackArtwork(artworkKey: product.artworkKey);
        },
      );
    }
    return _FallbackArtwork(artworkKey: product.artworkKey);
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Semantics(
        image: true,
        label: product.name.resolve(
          Localizations.localeOf(context).languageCode,
        ),
        child: _buildImage(),
      ),
    );
  }
}

class _FallbackArtwork extends StatelessWidget {
  const _FallbackArtwork({required this.artworkKey});

  final String artworkKey;

  @override
  Widget build(BuildContext context) {
    final visual = _ArtworkVisual.fromKey(artworkKey);
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: visual.colors,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          PositionedDirectional(
            top: -28,
            end: -18,
            child: _DecorativeCircle(
              size: 112,
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
          PositionedDirectional(
            bottom: -42,
            start: -22,
            child: _DecorativeCircle(
              size: 132,
              color: AppColors.primary.withValues(alpha: 0.16),
            ),
          ),
          Center(
            child: Container(
              width: 82,
              height: 82,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
              ),
              child: Icon(visual.icon, size: 42, color: AppColors.textOnDark),
            ),
          ),
        ],
      ),
    );
  }
}

class _DecorativeCircle extends StatelessWidget {
  const _DecorativeCircle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _ArtworkVisual {
  const _ArtworkVisual({required this.colors, required this.icon});

  factory _ArtworkVisual.fromKey(String key) {
    return switch (key) {
      'cake' => const _ArtworkVisual(
        colors: [Color(0xFF9E625B), Color(0xFF613D3A)],
        icon: Icons.cake_outlined,
      ),
      'chocolate' => const _ArtworkVisual(
        colors: [Color(0xFF70483B), Color(0xFF39261F)],
        icon: Icons.grid_view_rounded,
      ),
      'coffee' => const _ArtworkVisual(
        colors: [Color(0xFF9A7658), Color(0xFF5C4230)],
        icon: Icons.coffee_outlined,
      ),
      'savory' => const _ArtworkVisual(
        colors: [Color(0xFF3E7562), Color(0xFF123D32)],
        icon: Icons.bakery_dining_outlined,
      ),
      'tray' => const _ArtworkVisual(
        colors: [Color(0xFF3C6D5D), AppColors.deepGreen],
        icon: Icons.room_service_outlined,
      ),
      'roll' => const _ArtworkVisual(
        colors: [Color(0xFF426E42), Color(0xFF173D29)],
        icon: Icons.tapas_outlined,
      ),
      _ => const _ArtworkVisual(
        colors: [Color(0xFF396B5B), AppColors.deepGreen],
        icon: Icons.eco_outlined,
      ),
    };
  }

  final List<Color> colors;
  final IconData icon;
}
