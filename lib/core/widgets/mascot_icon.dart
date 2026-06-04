import 'package:flutter/material.dart';

import '../theme/brand_assets.dart';

/// The "bicho indefinido" — the single generic creature silhouette every member
/// shares. Only the [tint] changes; backed by the pre-rendered brand PNGs.
class MascotIcon extends StatelessWidget {
  const MascotIcon({super.key, required this.tint, this.size = 48});

  /// The silhouette ink color (must be a brand color — see [BrandAssets]).
  final Color tint;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      BrandAssets.bicho(tint),
      width: size,
      height: size,
      fit: BoxFit.contain,
    );
  }
}
