import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// A "carimbada" label — uppercase, with an optional colored dot, a border in
/// the state color, or filled. Used for state tags and filter chips.
class StampChip extends StatelessWidget {
  const StampChip({
    super.key,
    required this.label,
    required this.color,
    this.filled = false,
    this.showDot = true,
    this.onTap,
    this.fontSize = 11,
  });

  final String label;
  final Color color;
  final bool filled;
  final bool showDot;
  final VoidCallback? onTap;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final Color fg = filled ? AppColors.paper : color;
    final Widget content = Container(
      padding: EdgeInsets.symmetric(horizontal: fontSize * 1.1, vertical: fontSize * 0.6),
      decoration: BoxDecoration(
        color: filled ? color : Colors.transparent,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (showDot) ...<Widget>[
            Container(
              width: fontSize * 0.55,
              height: fontSize * 0.55,
              decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
            ),
            SizedBox(width: fontSize * 0.5),
          ],
          Text(
            label.toUpperCase(),
            style: AppTypography.stamp(fontSize, color: fg),
          ),
        ],
      ),
    );

    if (onTap == null) return content;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(100),
      child: content,
    );
  }
}
