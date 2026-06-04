import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../theme/brand_assets.dart';

/// The app's button color patterns.
enum AppButtonVariant {
  /// Main affirmative CTA — vermelhão.
  primary,

  /// Advance / neutral CTA — tinta (the dark, "greyish" button from the PDF).
  dark,

  /// Positive/ok — verde mato.
  success,

  /// Low-emphasis outlined action over paper.
  secondary,
}

/// The single standardized button used across the app.
///
/// One shape for everything: a lightly-rounded rectangle (less rounded than a
/// pill, matching the brand mockups), 56pt tall. Color comes from [variant];
/// the disabled state is a muted grey fill.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.trailingPaw = false,
    this.enabled = true,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool trailingPaw;
  final bool enabled;
  final bool expand;

  static const double _radius = 16;
  static const double _height = 56;

  @override
  Widget build(BuildContext context) {
    final bool active = enabled && onPressed != null;

    final (Color bg, Color fg, BorderSide? side) = switch (variant) {
      AppButtonVariant.primary => (AppColors.vermelhao, AppColors.paper, null),
      AppButtonVariant.dark => (AppColors.tinta, AppColors.paper, null),
      AppButtonVariant.success => (AppColors.verdeMato, AppColors.paper, null),
      AppButtonVariant.secondary => (
          Colors.transparent,
          AppColors.tinta,
          const BorderSide(color: AppColors.tinta, width: 1.5),
        ),
    };

    // Disabled: muted grey fill + muted ink (the PDF's greyed-out button).
    final Color effectiveBg =
        active ? bg : AppColors.tinta.withValues(alpha: 0.10);
    final Color effectiveFg = active ? fg : AppColors.inkMuted;
    final BorderSide? effectiveSide = active ? side : BorderSide.none;

    final Widget content = Container(
      height: _height,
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
              style: AppTypography.stamp(16, color: effectiveFg),
            ),
          ),
          if (trailingPaw) ...<Widget>[
            const SizedBox(width: 10),
            Image.asset(
              effectiveFg == AppColors.tinta || effectiveFg == AppColors.inkMuted
                  ? BrandAssets.pawTinta
                  : BrandAssets.pawPapel,
              width: 20,
              height: 20,
            ),
          ],
        ],
      ),
    );

    // Material rejects borderRadius + shape together; when we need a border we
    // express the radius through the shape instead.
    final ShapeBorder? shape =
        effectiveSide != null && effectiveSide != BorderSide.none
            ? RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(_radius),
                side: effectiveSide,
              )
            : null;

    return SizedBox(
      width: expand ? double.infinity : null,
      child: Material(
        color: effectiveBg,
        borderRadius: shape == null ? BorderRadius.circular(_radius) : null,
        shape: shape,
        child: InkWell(
          onTap: active ? onPressed : null,
          borderRadius: BorderRadius.circular(_radius),
          child: content,
        ),
      ),
    );
  }
}
