import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../invite/domain/invite_repository.dart';

class InvitesState extends Equatable {
  const InvitesState({
    this.loading = true,
    this.remaining = 0,
    this.unlimited = false,
  });

  final bool loading;
  final int remaining;
  final bool unlimited;

  InvitesState copyWith({bool? loading, int? remaining, bool? unlimited}) {
    return InvitesState(
      loading: loading ?? this.loading,
      remaining: remaining ?? this.remaining,
      unlimited: unlimited ?? this.unlimited,
    );
  }

  @override
  List<Object?> get props => <Object?>[loading, remaining, unlimited];
}

class InvitesCubit extends Cubit<InvitesState> {
  InvitesCubit({required InviteRepository inviteRepository})
      : _invites = inviteRepository,
        super(const InvitesState());

  final InviteRepository _invites;

  Future<void> load() async {
    final int remaining = await _invites.remainingInvites();
    final bool unlimited = await _invites.hasUnlimitedInvites();
    emit(state.copyWith(loading: false, remaining: remaining, unlimited: unlimited));
  }
}
