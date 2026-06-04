import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/brand_assets.dart';

/// The "falso brasão" — the rubber-stamp seal, the real brand logo. Backed by
/// the pre-rendered seal PNG and tilted slightly (a real stamp never lands
/// straight; the guide allows −3°..+3°).
class BrandEmblem extends StatelessWidget {
  const BrandEmblem({
    super.key,
    this.size = 96,
    this.color = AppColors.vermelhao,
    this.tilt = -2,
  });

  final double size;

  /// Selects the seal variant (vermelhão or tinta).
  final Color color;

  /// Tilt in degrees.
  final double tilt;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: tilt * math.pi / 180,
      child: Image.asset(
        BrandAssets.seal(color),
        width: size,
        height: size,
        fit: BoxFit.contain,
      ),
    );
  }
}
