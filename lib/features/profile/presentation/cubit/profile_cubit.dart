import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../catalog/domain/animal_state.dart';
import '../../../catalog/domain/catalog_repository.dart';
import '../../../member/domain/member.dart';
import '../../domain/profile_repository.dart';

class ProfileState extends Equatable {
  const ProfileState({this.loading = true, this.member, this.states = const <AnimalState>[]});

  final bool loading;
  final Member? member;
  final List<AnimalState> states;

  AnimalState? get currentState {
    if (member == null) return null;
    for (final AnimalState s in states) {
      if (s.id == member!.stateId) return s;
    }
    return null;
  }

  ProfileState copyWith({bool? loading, Member? member, List<AnimalState>? states}) {
    return ProfileState(
      loading: loading ?? this.loading,
      member: member ?? this.member,
      states: states ?? this.states,
    );
  }

  @override
  List<Object?> get props => <Object?>[loading, member, states];
}

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({
    required ProfileRepository profileRepository,
    required CatalogRepository catalogRepository,
  })  : _profile = profileRepository,
        _catalog = catalogRepository,
        super(const ProfileState());

  final ProfileRepository _profile;
  final CatalogRepository _catalog;

  Future<void> load() async {
    final Member member = await _profile.getCurrentMember();
    final List<AnimalState> states = await _catalog.getStates();
    emit(state.copyWith(loading: false, member: member, states: states));
  }

  Future<void> updateState(String stateId) async {
    final Member updated = await _profile.updateState(stateId);
    emit(state.copyWith(member: updated));
  }
}
