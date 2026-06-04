import 'package:flutter/material.dart';

import '../theme/brand_assets.dart';

/// A member's avatar: the shared bicho "stamped" in the member's tint inside a
/// bordered squircle. Backed by the pre-rendered brand avatar PNGs.
class MemberAvatar extends StatelessWidget {
  const MemberAvatar({super.key, required this.tint, this.size = 56});

  final Color tint;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      BrandAssets.avatar(tint),
      width: size,
      height: size,
      fit: BoxFit.contain,
    );
  }
}
