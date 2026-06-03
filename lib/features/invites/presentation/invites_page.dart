import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/di/injection.dart';
import '../../../core/l10n/l10n_extension.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/mascot_icon.dart';
import '../../../core/widgets/stamp_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../invite/domain/invite_repository.dart';
import 'cubit/invites_cubit.dart';

class InvitesPage extends StatelessWidget {
  const InvitesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<InvitesCubit>(
      create: (_) => InvitesCubit(inviteRepository: getIt<InviteRepository>())..load(),
      child: const _InvitesView(),
    );
  }
}

class _InvitesView extends StatelessWidget {
  const _InvitesView();

  void _invite(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.paper,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (BuildContext ctx) => _InviteSheet(parentContext: context),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppL10n l10n = context.l10n;
    return SafeArea(
      child: BlocBuilder<InvitesCubit, InvitesState>(
        builder: (BuildContext context, InvitesState state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator(color: AppColors.vermelhao));
          }
          final String bigNumber = state.unlimited ? '∞' : '${state.remaining}';
          final String caption = state.unlimited
              ? l10n.invitesUnlimited
              : (state.remaining == 1 ? l10n.invitesRemainingOne : l10n.invitesRemaining);
          return Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(l10n.invitesTitle, style: AppTypography.display(46)),
                const Spacer(),
                Center(
                  child: Column(
                    children: <Widget>[
                      MascotIcon(tint: AppColors.rosaMaracuja, size: 88),
                      const SizedBox(height: 24),
                      Text(
                        bigNumber,
                        style: AppTypography.archivo(
                          fontSize: 96,
                          fontWeight: FontWeight.w900,
                          color: AppColors.vermelhao,
                        ),
                      ),
                      Text(caption, style: AppTypography.kicker()),
                      const SizedBox(height: 20),
                      Text(
                        l10n.invitesBody,
                        textAlign: TextAlign.center,
                        style: AppTypography.hanken(fontSize: 16, height: 1.4),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                StampButton(label: l10n.invitesButton, onPressed: () => _invite(context)),
                const SizedBox(height: 12),
                Center(
                  child: Text(
                    l10n.invitesFooter,
                    textAlign: TextAlign.center,
                    style: AppTypography.hanken(fontSize: 12, color: AppColors.inkMuted),
                  ),
                ),
                const Spacer(),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Sheet shown after "CONVIDAR UM ANIMAL": shows the (mock) link and lets you
/// preview the invitee flow.
class _InviteSheet extends StatelessWidget {
  const _InviteSheet({required this.parentContext});

  final BuildContext parentContext;

  @override
  Widget build(BuildContext context) {
    final AppL10n l10n = context.l10n;
    const String link = 'osanimais.club/i/demo';
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(l10n.inviteSheetTitle, style: AppTypography.display(28)),
            const SizedBox(height: 8),
            Text(
              l10n.inviteSheetBody,
              style: AppTypography.hanken(fontSize: 14, color: AppColors.inkMuted, height: 1.35),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: AppColors.tinta, width: 1.5),
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      link,
                      style: AppTypography.hanken(fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const Icon(Icons.copy_rounded, size: 18, color: AppColors.inkMuted),
                ],
              ),
            ),
            const SizedBox(height: 18),
            StampButton(
              label: l10n.inviteSheetPreview,
              background: AppColors.tinta,
              onPressed: () {
                Navigator.of(context).pop();
                parentContext.push(Routes.inviteFor('demo'));
              },
            ),
          ],
        ),
      ),
    );
  }
}
