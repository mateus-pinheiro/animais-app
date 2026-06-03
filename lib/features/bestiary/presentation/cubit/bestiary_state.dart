part of 'bestiary_cubit.dart';

enum BestiaryStatus { loading, ready, error }

class BestiaryState extends Equatable {
  const BestiaryState({
    this.status = BestiaryStatus.loading,
    this.allMembers = const <Member>[],
    this.states = const <AnimalState>[],
    this.currentUser,
    this.invitesRemaining = 0,
    this.searchQuery = '',
    this.stateFilterId,
    this.needsName = false,
  });

  final BestiaryStatus status;

  /// Full roster (founder included).
  final List<Member> allMembers;

  final List<AnimalState> states;
  final Member? currentUser;
  final int invitesRemaining;
  final String searchQuery;

  /// `null` = "TODOS".
  final String? stateFilterId;

  /// True until the user sets their real name — drives the blocking dialog.
  final bool needsName;

  /// Total animals loose (drives the subtitle) — the whole roster.
  int get looseCount => allMembers.length;

  AnimalState? stateById(String id) {
    for (final AnimalState s in states) {
      if (s.id == id) return s;
    }
    return null;
  }

  /// Roster shown in the list: everyone but you, filtered by search + state.
  List<Member> get visibleMembers {
    final String q = searchQuery.trim().toLowerCase();
    return allMembers.where((Member m) {
      if (m.isCurrentUser) return false;
      if (stateFilterId != null && m.stateId != stateFilterId) return false;
      if (q.isNotEmpty) {
        final bool hit = m.animalName.toLowerCase().contains(q) ||
            m.realName.toLowerCase().contains(q);
        if (!hit) return false;
      }
      return true;
    }).toList();
  }

  BestiaryState copyWith({
    BestiaryStatus? status,
    List<Member>? allMembers,
    List<AnimalState>? states,
    Member? currentUser,
    int? invitesRemaining,
    String? searchQuery,
    String? stateFilterId,
    bool clearFilter = false,
    bool? needsName,
  }) {
    return BestiaryState(
      status: status ?? this.status,
      allMembers: allMembers ?? this.allMembers,
      states: states ?? this.states,
      currentUser: currentUser ?? this.currentUser,
      invitesRemaining: invitesRemaining ?? this.invitesRemaining,
      searchQuery: searchQuery ?? this.searchQuery,
      stateFilterId: clearFilter ? null : (stateFilterId ?? this.stateFilterId),
      needsName: needsName ?? this.needsName,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        allMembers,
        states,
        currentUser,
        invitesRemaining,
        searchQuery,
        stateFilterId,
        needsName,
      ];
}
