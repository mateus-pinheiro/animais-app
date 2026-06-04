import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/di/injection.dart';
import '../../../core/l10n/l10n_extension.dart';
import '../../../core/share/selo_share.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/trofeu_animal_3d.dart';
import '../../../l10n/app_localizations.dart';
import '../../member/domain/member.dart';
import '../../profile/domain/profile_repository.dart';

/// 3.9 — "Bem-vindo à manada". The invite has burned; you're officially in.
class WelcomePage extends StatelessWidget {
  const WelcomePage({
    super.key,
    required this.token,
    required this.animalName,
    required this.animalId,
  });

  final String token;
  final String animalName;
  final String animalId;

  Future<void> _share(BuildContext context) async {
    // Pull the member to get the sequential number + tint for the seal.
    final Member me = await getIt<ProfileRepository>().getCurrentMember();
    if (!context.mounted) return;
    await shareSeloMembro(
      context,
      animalName: animalName,
      memberNumber: me.memberNumber,
      tint: Color(me.avatarColorValue),
    );
  }

  Future<void> _enter(BuildContext context) async {
    // Persist the animal you came in as, then head to the bestiary.
    await getIt<ProfileRepository>()
        .updateAnimal(animalId: animalId, animalName: animalName);
    if (context.mounted) context.go(Routes.bestiary);
  }

  @override
  Widget build(BuildContext context) {
    final AppL10n l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.paper,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
          child: Column(
            children: <Widget>[
              const SizedBox(height: 16),
              Transform.rotate(
                angle: -2 * math.pi / 180,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.vermelhao, width: 2),
                  ),
                  child: Text(
                    l10n.welcomeTag,
                    style: AppTypography.stamp(15, color: AppColors.vermelhao),
                  ),
                ),
              ),
              const Spacer(),
              TrofeuAnimal3D(size: 300),
              const SizedBox(height: 26),
              Text(l10n.welcomeEnteredAs, style: AppTypography.kicker()),
              const SizedBox(height: 8),
              Text(
                animalName.toUpperCase(),
                textAlign: TextAlign.center,
                style: AppTypography.display(46, color: AppColors.vermelhao),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.welcomeBody,
                textAlign: TextAlign.center,
                style: AppTypography.hanken(fontSize: 16, color: AppColors.inkMuted, height: 1.45),
              ),
              const Spacer(),
              AppButton(
                label: 'Compartilhar selo',
                variant: AppButtonVariant.secondary,
                onPressed: () => _share(context),
              ),
              const SizedBox(height: 12),
              AppButton(
                label: l10n.welcomeButton,
                variant: AppButtonVariant.dark,
                trailingPaw: true,
                onPressed: () => _enter(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
