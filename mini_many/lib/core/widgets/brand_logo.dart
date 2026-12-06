import 'package:flutter/material.dart';

import '../constants/app_assets.dart';

class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.height = 44});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.logo,
      height: height,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      semanticLabel: 'Mini & Many',
    );
  }
}
