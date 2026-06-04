import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/l10n/l10n_extension.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/brand_emblem.dart';
import '../../../core/widgets/mascot_icon.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/wobble.dart';
import '../../../l10n/app_localizations.dart';
import '../../invite/domain/invite.dart';
import 'edge_state_page.dart';
import 'widgets/flow_scaffold.dart';
import 'widgets/invite_builder.dart';

/// 3.5 — "O que é o clube". Entry point of the invite flow; if the token isn't
/// pending it shows the matching edge state instead.
class InviteOpeningPage extends StatelessWidget {
  const InviteOpeningPage({super.key, required this.token});

  final String token;

  @override
  Widget build(BuildContext context) {
    return InviteBuilder(
      token: token,
      builder: (BuildContext context, Invite invite) {
        if (invite.status != InviteStatus.pending) {
          return EdgeStatePage(status: invite.status);
        }
        return _Opening(invite: invite);
      },
    );
  }
}

class _Opening extends StatelessWidget {
  const _Opening({required this.invite});

  final Invite invite;

  @override
  Widget build(BuildContext context) {
    final AppL10n l10n = context.l10n;
    return FlowScaffold(
      footer: l10n.openingFooter,
      bottom: Wobble(
        rotationDegrees: 0,
        scaleAmount: 0.03,
        period: const Duration(milliseconds: 900),
        child: AppButton(
          label: l10n.openingButton,
          variant: AppButtonVariant.dark,
          trailingPaw: true,
          onPressed: () => context.push(Routes.verdictFor(invite.token)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SizedBox(height: 8),
          const Center(
            child: Wobble(
              rotationDegrees: 2.5,
              child: BrandEmblem(size: 96, tilt: -3),
            ),
          ),
          const SizedBox(height: 28),
          Text(l10n.openingTag, style: AppTypography.kicker(color: AppColors.inkMuted)),
          const SizedBox(height: 10),
          Text.rich(
            TextSpan(
              children: <InlineSpan>[
                TextSpan(text: '${l10n.openingHeadlineLine1}\n', style: AppTypography.display(40)),
                TextSpan(
                  text: l10n.openingHeadlineLine2,
                  style: AppTypography.display(40, color: AppColors.vermelhao),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            l10n.openingBody,
            style: AppTypography.hanken(fontSize: 16, height: 1.45),
          ),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              MascotIcon(tint: AppColors.vermelhao, size: 36),
              const SizedBox(width: 12),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    style: AppTypography.hanken(fontSize: 15, height: 1.4),
                    children: <InlineSpan>[
                      TextSpan(
                        text: invite.inviterName,
                        style: AppTypography.hanken(fontSize: 15, fontWeight: FontWeight.w800),
                      ),
                      TextSpan(text: ' ${_recognizedTail(l10n, invite.inviterName)}\n'),
                      TextSpan(
                        text: l10n.openingLooseCount(invite.looseCount),
                        style: AppTypography.hanken(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.vermelhao,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
        ],
      ),
    );
  }

  /// "X te reconheceu como um dos nossos." with the name already bolded above.
  String _recognizedTail(AppL10n l10n, String inviter) {
    final String full = l10n.openingRecognized(inviter);
    return full.startsWith(inviter) ? full.substring(inviter.length).trimLeft() : full;
  }
}
