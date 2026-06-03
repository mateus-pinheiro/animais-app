import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

/// Shared chrome for the invite-flow screens: paper background, optional back
/// link, scrollable body, and a pinned bottom area for actions + footer.
class FlowScaffold extends StatelessWidget {
  const FlowScaffold({
    super.key,
    required this.child,
    this.showBack = false,
    this.bottom,
    this.footer,
  });

  final Widget child;
  final bool showBack;

  /// Pinned action area (e.g. the primary button).
  final Widget? bottom;

  /// Tiny uppercase footer line under the action.
  final String? footer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paper,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              if (showBack)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => Navigator.of(context).maybePop(),
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    icon: const Icon(Icons.arrow_back, size: 16, color: AppColors.inkMuted),
                    label: Text(
                      '← ${context.l10n.back}',
                      style: AppTypography.stamp(13, color: AppColors.inkMuted),
                    ),
                  ),
                ),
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
