import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/di/injection.dart';
import '../../../core/l10n/l10n_extension.dart';
import '../../../core/share/selo_share.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/state_colors.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/member_avatar.dart';
import '../../../core/widgets/stamp_chip.dart';
import '../../../core/widgets/trofeu_3d_modal.dart';
import '../../../l10n/app_localizations.dart';
import '../../bestiary/presentation/widgets/status_sheet.dart';
import '../../catalog/domain/catalog_repository.dart';
import '../../member/domain/member.dart';
import '../domain/profile_repository.dart';
import 'cubit/profile_cubit.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProfileCubit>(
      create: (_) => ProfileCubit(
        profileRepository: getIt<ProfileRepository>(),
        catalogRepository: getIt<CatalogRepository>(),
      )..load(),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  Future<void> _editStatus(BuildContext context, ProfileState state) async {
    final Member? me = state.member;
    if (me == null) return;
    final String? picked = await showStatusSheet(
      context,
      states: state.states,
      currentStateId: me.stateId,
    );
    if (picked != null && context.mounted) {
      await context.read<ProfileCubit>().updateState(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppL10n l10n = context.l10n;
    return SafeArea(
      child: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (BuildContext context, ProfileState state) {
          if (state.loading || state.member == null) {
            return const Center(child: CircularProgressIndicator(color: AppColors.vermelhao));
          }
          final Member me = state.member!;
          return Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(l10n.youTitle, style: AppTypography.display(46)),
                const SizedBox(height: 24),
                Center(
                  child: Column(
                    children: <Widget>[
                      MemberAvatar(tint: Color(me.avatarColorValue), size: 120),
                      const SizedBox(height: 20),
                      Text(me.animalName, style: AppTypography.display(34)),
                      const SizedBox(height: 8),
                      Text(
                        '${me.realName} · ${l10n.memberPrefix} #${me.memberNumber.toString().padLeft(3, '0')}',
                        style: AppTypography.hanken(fontSize: 15, color: AppColors.inkMuted),
                      ),
                      const SizedBox(height: 16),
                      if (state.currentState != null)
                        StampChip(
                          label: state.currentState!.name,
                          color: StateColors.of(state.currentState!.id),
                          fontSize: 13,
                          onTap: () => _editStatus(context, state),
                        ),
                    ],
                  ),
                ),
                const Spacer(),
                AppButton(
                  label: 'Ver meu 3D',
                  variant: AppButtonVariant.dark,
                  onPressed: () => showTrofeu3D(
                    context,
                    color: Color(me.avatarColorValue),
                  ),
                ),
                const SizedBox(height: 12),
                AppButton(
                  label: 'Compartilhar selo',
                  variant: AppButtonVariant.secondary,
                  onPressed: () => shareSeloMembro(
                    context,
                    animalName: me.animalName,
                    memberNumber: me.memberNumber,
                    tint: Color(me.avatarColorValue),
                  ),
                ),
                const SizedBox(height: 8),
                Center(
                  child: TextButton(
                    onPressed: () => context.push(Routes.flows),
                    child: Text(
                      'Fluxos & estados (demo)',
                      style: AppTypography.hanken(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
