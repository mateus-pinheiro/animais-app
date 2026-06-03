import 'package:equatable/equatable.dart';

/// Lifecycle states an invite link can resolve to.
enum InviteStatus {
  /// Valid and unused — the happy path through the invite flow.
  pending,

  /// Older than 7 days, nobody joined.
  expired,

  /// Someone already redeemed it.
  used,

  /// The viewer is already a member.
  alreadyMember,

  /// Never existed or arrived broken.
  invalid,
}

/// An invite link and the "bet" the inviter placed on which animal you are.
class Invite extends Equatable {
  const Invite({
    required this.token,
    required this.status,
    required this.inviterName,
    required this.betAnimalId,
    required this.betAnimalName,
    required this.justification,
    required this.looseCount,
  });

  final String token;
  final InviteStatus status;

  /// Who pulled you in (e.g. "Lontrão").
  final String inviterName;

  final String betAnimalId;

  /// The animal the inviter bet you are (e.g. "Jararaca").
  final String betAnimalName;

  /// The verdict's one-liner ("Porque você acorda mordendo").
  final String justification;

  /// How many animals are already loose in the club.
  final int looseCount;

  @override
  List<Object?> get props => <Object?>[
        token,
        status,
        inviterName,
        betAnimalId,
        betAnimalName,
        justification,
        looseCount,
      ];
}
