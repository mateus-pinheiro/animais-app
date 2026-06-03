import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'mascot_icon.dart';

/// A member's avatar: the shared mascot "stamped" in the member's tint inside
/// a bordered squircle on paper.
class MemberAvatar extends StatelessWidget {
  const MemberAvatar({
    super.key,
    required this.tint,
    this.size = 56,
    this.bordered = true,
  });

  final Color tint;
  final double size;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(size * 0.26),
        border: bordered
            ? Border.all(color: AppColors.tinta, width: size * 0.035)
            : null,
      ),
      alignment: Alignment.center,
      child: MascotIcon(tint: tint, size: size * 0.68),
    );
  }
}
