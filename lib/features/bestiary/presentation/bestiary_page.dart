import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injection.dart';
import '../../../core/l10n/l10n_extension.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/state_colors.dart';
import '../../../core/widgets/brand_emblem.dart';
import '../../../core/widgets/stamp_chip.dart';
import '../../../l10n/app_localizations.dart';
import '../../catalog/domain/animal_state.dart';
import '../../catalog/domain/catalog_repository.dart';
import '../../invite/domain/invite_repository.dart';
import '../../member/domain/member.dart';
import '../../member/domain/member_repository.dart';
import '../../profile/domain/profile_repository.dart';
import 'cubit/bestiary_cubit.dart';
import 'widgets/member_row.dart';
import 'widgets/name_dialog.dart';
import 'widgets/status_sheet.dart';

class BestiaryPage extends StatelessWidget {
  const BestiaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<BestiaryCubit>(
      create: (_) => BestiaryCubit(
        memberRepository: getIt<MemberRepository>(),
        catalogRepository: getIt<CatalogRepository>(),
        profileRepository: getIt<ProfileRepository>(),
        inviteRepository: getIt<InviteRepository>(),
      )..load(),
      child: const _BestiaryView(),
    );
  }
}

class _BestiaryView extends StatefulWidget {
  const _BestiaryView();

  @override
  State<_BestiaryView> createState() => _BestiaryViewState();
}

class _BestiaryViewState extends State<_BestiaryView> {
  final TextEditingController _search = TextEditingController();
  bool _namePrompted = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _maybePromptName(BestiaryState state) async {
    if (_namePrompted || !state.needsName) return;
    _namePrompted = true;
    final String? name = await showNameDialog(context);
    if (name != null && mounted) {
      await context.read<BestiaryCubit>().updateMyName(name);
    }
  }

  Future<void> _openStatusSheet(BestiaryState state) async {
    final Member? me = state.currentUser;
    if (me == null) return;
    final String? picked = await showStatusSheet(
      context,
      states: state.states,
      currentStateId: me.stateId,
    );
    if (picked != null && mounted) {
      await context.read<BestiaryCubit>().updateMyState(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BestiaryCubit, BestiaryState>(
      listenWhen: (BestiaryState p, BestiaryState c) =>
          c.status == BestiaryStatus.ready,
      listener: (BuildContext context, BestiaryState state) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _maybePromptName(state));
      },
      builder: (BuildContext context, BestiaryState state) {
        if (state.status == BestiaryStatus.loading) {
          return const Center(child: CircularProgressIndicator(color: AppColors.vermelhao));
        }
        if (state.status == BestiaryStatus.error) {
          return Center(
            child: Text('Deu zebra.', style: AppTypography.display(24)),
          );
        }
        return _content(context, state);
      },
    );
  }

  Widget _content(BuildContext context, BestiaryState state) {
    final AppL10n l10n = context.l10n;
    final BestiaryCubit cubit = context.read<BestiaryCubit>();
    final List<Member> members = state.visibleMembers;

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _header(context, l10n, state),
                  const SizedBox(height: 14),
                  Text(l10n.bestiaryTitle, style: AppTypography.display(46)),
                  const SizedBox(height: 4),
                  Text(
                    l10n.bestiarySubtitle(state.looseCount),
                    style: AppTypography.hanken(fontSize: 14, color: AppColors.inkMuted),
                  ),
                  const SizedBox(height: 16),
                  _statusCard(context, l10n, state),
                  const SizedBox(height: 16),
                  _searchBar(context, l10n, cubit),
                  const SizedBox(height: 14),
                  _filters(context, l10n, state, cubit),
                  const SizedBox(height: 4),
                ],
              ),
            ),
          ),
          if (members.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Center(
                  child: Text(
                    l10n.noResults,
                    textAlign: TextAlign.center,
                    style: AppTypography.hanken(fontSize: 15, color: AppColors.inkMuted),
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              sliver: SliverList.separated(
                itemCount: members.length,
                separatorBuilder: (BuildContext _, int _) => const Divider(),
                itemBuilder: (BuildContext context, int i) {
                  final Member m = members[i];
                  return MemberRow(member: m, state: state.stateById(m.stateId));
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context, AppL10n l10n, BestiaryState state) {
    return Row(
      children: <Widget>[
        const BrandEmblem(size: 44, tilt: -3),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            l10n.clubName,
            style: AppTypography.archivo(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: AppColors.vermelhao,
              letterSpacing: 0.5,
            ),
          ),
        ),
        StampChip(
          label: l10n.invitesPill(state.invitesRemaining),
          color: AppColors.vermelhao,
          fontSize: 11,
        ),
      ],
    );
  }

  Widget _statusCard(BuildContext context, AppL10n l10n, BestiaryState state) {
    final Member? me = state.currentUser;
    final AnimalState? myState = me == null ? null : state.stateById(me.stateId);
    return InkWell(
      onTap: () => _openStatusSheet(state),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.vermelhao,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '${(me?.animalName ?? '').toUpperCase()} · ${(me?.realName ?? '').toUpperCase()}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.hanken(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.paper.withValues(alpha: 0.7),
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(l10n.statusCardTitle, style: AppTypography.display(26, color: AppColors.paper)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            _statusPill(myState),
          ],
        ),
      ),
    );
  }

  Widget _statusPill(AnimalState? myState) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            (myState?.name ?? '—').toUpperCase(),
            style: AppTypography.stamp(12, color: AppColors.vermelhao),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: AppColors.vermelhao),
        ],
      ),
    );
  }

  Widget _searchBar(BuildContext context, AppL10n l10n, BestiaryCubit cubit) {
    return TextField(
      controller: _search,
      onChanged: cubit.search,
      style: AppTypography.hanken(fontSize: 16, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        hintText: l10n.searchHint,
        hintStyle: AppTypography.hanken(fontSize: 16, color: AppColors.inkMuted),
        prefixIcon: const Icon(Icons.search_rounded, color: AppColors.inkMuted),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: const BorderSide(color: AppColors.tinta, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: const BorderSide(color: AppColors.vermelhao, width: 2),
        ),
      ),
    );
  }

  Widget _filters(BuildContext context, AppL10n l10n, BestiaryState state, BestiaryCubit cubit) {
    return SizedBox(
      height: 38,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: <Widget>[
          StampChip(
            label: l10n.filterAll,
            color: AppColors.tinta,
            filled: state.stateFilterId == null,
            showDot: false,
            onTap: () => cubit.filterByState(null),
            fontSize: 12,
          ),
          const SizedBox(width: 8),
          for (final AnimalState s in state.states) ...<Widget>[
            StampChip(
              label: s.name,
              color: StateColors.of(s.id),
              filled: state.stateFilterId == s.id,
              onTap: () => cubit.filterByState(s.id),
              fontSize: 12,
            ),
            const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}
