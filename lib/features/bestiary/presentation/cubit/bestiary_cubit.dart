import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../catalog/domain/animal_state.dart';
import '../../../catalog/domain/catalog_repository.dart';
import '../../../invite/domain/invite_repository.dart';
import '../../../member/domain/member.dart';
import '../../../member/domain/member_repository.dart';
import '../../../profile/domain/profile_repository.dart';

part 'bestiary_state.dart';

class BestiaryCubit extends Cubit<BestiaryState> {
  BestiaryCubit({
    required MemberRepository memberRepository,
    required CatalogRepository catalogRepository,
    required ProfileRepository profileRepository,
    required InviteRepository inviteRepository,
  })  : _members = memberRepository,
        _catalog = catalogRepository,
        _profile = profileRepository,
        _invites = inviteRepository,
        super(const BestiaryState());

  final MemberRepository _members;
  final CatalogRepository _catalog;
  final ProfileRepository _profile;
  final InviteRepository _invites;

  Future<void> load() async {
    emit(state.copyWith(status: BestiaryStatus.loading));
    try {
      final List<Member> members = await _members.getMembers();
      final List<AnimalState> states = await _catalog.getStates();
      final Member current = await _profile.getCurrentMember();
      final int remaining = await _invites.remainingInvites();
      final bool hasName = await _profile.hasName();
      emit(state.copyWith(
        status: BestiaryStatus.ready,
        allMembers: members,
        states: states,
        currentUser: current,
        invitesRemaining: remaining,
        needsName: !hasName,
      ));
    } catch (_) {
      emit(state.copyWith(status: BestiaryStatus.error));
    }
  }

  void search(String query) => emit(state.copyWith(searchQuery: query));

  void filterByState(String? stateId) {
    if (stateId == null) {
      emit(state.copyWith(clearFilter: true));
    } else if (stateId == state.stateFilterId) {
      emit(state.copyWith(clearFilter: true)); // toggle off
    } else {
      emit(state.copyWith(stateFilterId: stateId));
    }
  }

  Future<void> updateMyState(String stateId) async {
    await _profile.updateState(stateId);
    final List<Member> members = await _members.getMembers();
    final Member current = await _profile.getCurrentMember();
    emit(state.copyWith(allMembers: members, currentUser: current));
  }

  Future<Member> updateMyName(String name) async {
    final Member updated = await _profile.updateName(name);
    final List<Member> members = await _members.getMembers();
    emit(state.copyWith(allMembers: members, currentUser: updated, needsName: false));
    return updated;
  }
}
