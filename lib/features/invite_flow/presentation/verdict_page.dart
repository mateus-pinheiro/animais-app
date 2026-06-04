import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/l10n/l10n_extension.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/brand_emblem.dart';
import '../../../core/widgets/mascot_icon.dart';
import '../../../core/widgets/stamp_in.dart';
import '../../../l10n/app_localizations.dart';
import '../../invite/domain/invite.dart';
import 'widgets/flow_scaffold.dart';
import 'widgets/invite_builder.dart';

/// 3.6 — "A chegada / O Veredito".
class VerdictPage extends StatelessWidget {
  const VerdictPage({super.key, required this.token});

  final String token;

  @override
  Widget build(BuildContext context) {
    return InviteBuilder(
      token: token,
      builder: (BuildContext context, Invite invite) => _Verdict(invite: invite),
    );
  }
}

class _Verdict extends StatelessWidget {
  const _Verdict({required this.invite});

  final Invite invite;

  @override
  Widget build(BuildContext context) {
    final AppL10n l10n = context.l10n;
    return FlowScaffold(
      showBack: true,
      footer: l10n.verdictFooter,
      bottom: Column(
        children: <Widget>[
          AppButton(
            label: l10n.verdictAccept,
            trailingPaw: true,
            onPressed: () => context.push(
              '${Routes.authFor(invite.token)}?animal=${Uri.encodeComponent(invite.betAnimalName)}&animalId=${invite.betAnimalId}',
            ),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => context.push(Routes.selectorFor(invite.token)),
            child: Text(
              l10n.verdictReject(invite.betAnimalName),
              style: AppTypography.hanken(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.inkMuted,
              ).copyWith(decoration: TextDecoration.underline),
            ),
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          const SizedBox(height: 8),
          const BrandEmblem(size: 52, color: AppColors.tinta, tilt: -2),
          const SizedBox(height: 18),
          Text.rich(
            TextSpan(
              style: AppTypography.hanken(fontSize: 15),
              children: <InlineSpan>[
                TextSpan(
                  text: invite.inviterName,
                  style: AppTypography.hanken(fontSize: 15, fontWeight: FontWeight.w800),
                ),
                TextSpan(text: ' ${_pulledTail(l10n, invite.inviterName)}'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          StampIn(
            delay: const Duration(milliseconds: 220),
            child: _verdictCard(context, l10n),
          ),
          const SizedBox(height: 24),
          _avatarRow(),
          const SizedBox(height: 12),
          Text(
            l10n.verdictLooseCount(invite.looseCount),
            style: AppTypography.hanken(fontSize: 14, color: AppColors.inkMuted),
          ),
        ],
      ),
    );
  }

  Widget _verdictCard(BuildContext context, AppL10n l10n) {
    return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        decoration: BoxDecoration(
          color: AppColors.paper,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.vermelhao, width: 2),
        ),
        child: Column(
          children: <Widget>[
            Text(
              '· ${l10n.verdictTag} ·',
              style: AppTypography.stamp(12, color: AppColors.vermelhao),
            ),
            const SizedBox(height: 10),
            Text(l10n.verdictHammer, style: AppTypography.hanken(fontSize: 15)),
            const SizedBox(height: 12),
            MascotIcon(tint: AppColors.vermelhao, size: 44),
            const SizedBox(height: 8),
            Text(
              invite.betAnimalName.toUpperCase(),
              textAlign: TextAlign.center,
              style: AppTypography.display(46, color: AppColors.vermelhao),
            ),
            const SizedBox(height: 10),
            Text(
              '“${invite.justification}”',
              textAlign: TextAlign.center,
              style: AppTypography.hanken(
                fontSize: 15,
                color: AppColors.inkMuted,
              ).copyWith(fontStyle: FontStyle.italic),
            ),
          ],
        ),
    );
  }

  Widget _avatarRow() {
    const List<Color> colors = AppColors.avatarPalette;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        for (int i = 0; i < colors.length; i++)
          Transform.translate(
            offset: Offset(-10.0 * i, 0),
            child: Container(
              decoration: const BoxDecoration(color: AppColors.paper, shape: BoxShape.circle),
              padding: const EdgeInsets.all(2),
              child: MascotIcon(tint: colors[i], size: 28),
            ),
          ),
        Transform.translate(
          offset: Offset(-10.0 * colors.length, 0),
          child: Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(color: AppColors.tinta, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text('+17', style: AppTypography.stamp(11, color: AppColors.paper)),
          ),
        ),
      ],
    );
  }

  String _pulledTail(AppL10n l10n, String inviter) {
    final String full = l10n.verdictPulled(inviter);
    return full.startsWith(inviter) ? full.substring(inviter.length).trimLeft() : full;
  }
}
