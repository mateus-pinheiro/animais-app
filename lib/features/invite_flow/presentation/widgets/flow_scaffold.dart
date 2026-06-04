import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

/// Shared chrome for the invite-flow screens: paper background, an optional
/// standard app-bar back arrow, a scrollable body, and a pinned bottom area for
/// actions + footer.
class FlowScaffold extends StatelessWidget {
  const FlowScaffold({
    super.key,
    required this.child,
    this.showBack = false,
    this.bottom,
    this.footer,
  });

  final Widget child;

  /// Shows the platform-default back arrow in a transparent app bar.
  final bool showBack;

  /// Pinned action area (e.g. the primary button).
  final Widget? bottom;

  /// Tiny uppercase footer line under the action.
  final String? footer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paper,
      appBar: showBack
          ? AppBar(
              backgroundColor: AppColors.paper,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              foregroundColor: AppColors.tinta,
            )
          : null,
      body: SafeArea(
        top: !showBack,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Expanded(
                child: SingleChildScrollView(
                  child: child,
                ),
              ),
              if (bottom != null) ...<Widget>[
                const SizedBox(height: 12),
                bottom!,
              ],
              if (footer != null) ...<Widget>[
                const SizedBox(height: 12),
                Text(
                  footer!,
                  textAlign: TextAlign.center,
                  style: AppTypography.hanken(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.inkMuted,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
