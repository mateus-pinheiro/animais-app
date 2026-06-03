import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/l10n_extension.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../l10n/app_localizations.dart';

/// The persistent tab scaffold: BESTIÁRIO · CONVITES · VOCÊ over a dark
/// (tinta) bottom bar with the active tab in amarelo pequi.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final AppL10n l10n = context.l10n;
    final List<String> labels = <String>[l10n.navBestiary, l10n.navInvites, l10n.navYou];

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(color: AppColors.tinta),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Row(
              children: <Widget>[
                for (int i = 0; i < labels.length; i++)
                  Expanded(
                    child: InkWell(
                      onTap: () => navigationShell.goBranch(
                        i,
                        initialLocation: i == navigationShell.currentIndex,
                      ),
                      child: Center(
                        child: Text(
                          labels[i],
                          style: AppTypography.stamp(
                            14,
                            color: i == navigationShell.currentIndex
                                ? AppColors.amareloPequi
                                : AppColors.paper.withValues(alpha: 0.6),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
