import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/l10n/l10n_extension.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/brand_emblem.dart';
import '../../../core/widgets/mascot_icon.dart';
import '../../../core/widgets/stamp_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../invite/domain/invite.dart';

/// The four "estado de borda" screens (expired / used / already-member /
/// invalid). Same skeleton — emblem, colored mascot, headline, body, footer —
/// varying by [status].
class EdgeStatePage extends StatelessWidget {
  const EdgeStatePage({super.key, required this.status});

  final InviteStatus status;

  @override
  Widget build(BuildContext context) {
    final AppL10n l10n = context.l10n;
    final (Color color, String title, String body) = switch (status) {
      InviteStatus.expired => (AppColors.amareloPequi, l10n.expiredTitle, l10n.expiredBody),
      InviteStatus.used => (AppColors.rosaMaracuja, l10n.usedTitle, l10n.usedBody),
      InviteStatus.alreadyMember => (AppColors.verdeMato, l10n.memberTitle, l10n.memberBody),
      InviteStatus.invalid => (AppColors.vermelhao, l10n.invalidTitle, l10n.invalidBody),
      InviteStatus.pending => (AppColors.vermelhao, l10n.invalidTitle, l10n.invalidBody),
    };
    final bool isMember = status == InviteStatus.alreadyMember;

    return Scaffold(
      backgroundColor: AppColors.paper,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            children: <Widget>[
              const SizedBox(height: 8),
              const BrandEmblem(size: 56, color: AppColors.tinta, tilt: -2),
              const Spacer(),
              MascotIcon(tint: color, size: 92),
              const SizedBox(height: 28),
              Text(title, textAlign: TextAlign.center, style: AppTypography.display(38, color: color)),
              const SizedBox(height: 14),
              Text(
                body,
                textAlign: TextAlign.center,
                style: AppTypography.hanken(fontSize: 16, color: AppColors.inkMuted, height: 1.4),
              ),
              const Spacer(),
              if (isMember)
                StampButton(
                  label: l10n.memberButton,
                  background: AppColors.verdeMato,
                  onPressed: () => context.go(Routes.bestiary),
                )
              else
                Text(
                  l10n.edgeFooter,
                  textAlign: TextAlign.center,
                  style: AppTypography.hanken(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.inkMuted,
                    letterSpacing: 0.5,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
