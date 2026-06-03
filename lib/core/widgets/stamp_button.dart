import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// The full-width primary action button: a solid "stamp" with uppercase label.
class StampButton extends StatelessWidget {
  const StampButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.background = AppColors.vermelhao,
    this.foreground = AppColors.paper,
    this.trailing,
    this.enabled = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color background;
  final Color foreground;
  final String? trailing;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final bool active = enabled && onPressed != null;
    return Opacity(
      opacity: active ? 1 : 0.45,
      child: Material(
        color: background,
        borderRadius: BorderRadius.circular(100),
        child: InkWell(
          onTap: active ? onPressed : null,
          borderRadius: BorderRadius.circular(100),
          child: Container(
            height: 58,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Flexible(
                  child: Text(
                    label.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: AppTypography.stamp(16, color: foreground),
                  ),
                ),
                if (trailing != null) ...<Widget>[
                  const SizedBox(width: 8),
                  Text(trailing!, style: TextStyle(fontSize: 16, color: foreground)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
