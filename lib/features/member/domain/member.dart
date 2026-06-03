import 'package:equatable/equatable.dart';

/// A member of the club — a person who has officially become an animal.
class Member extends Equatable {
  const Member({
    required this.id,
    required this.memberNumber,
    required this.realName,
    required this.animalId,
    required this.animalName,
    required this.stateId,
    required this.avatarColorValue,
    required this.pawCount,
    this.isCurrentUser = false,
    this.isFounder = false,
  });

  final String id;

  /// Sequential club number, shown as `#002`.
  final int memberNumber;

  final String realName;

  final String animalId;

  /// Denormalized animal display name (e.g. "Lontra").
  final String animalName;

  /// Current "estado animal" id, resolved against the catalog for display.
  final String stateId;

  /// ARGB value of this member's avatar tint.
  final int avatarColorValue;

  /// Placeholder paw count — meaning TBD.
  final int pawCount;

  final bool isCurrentUser;
  final bool isFounder;

  Member copyWith({
    String? stateId,
    String? realName,
    String? animalId,
    String? animalName,
  }) {
    return Member(
      id: id,
      memberNumber: memberNumber,
      realName: realName ?? this.realName,
      animalId: animalId ?? this.animalId,
      animalName: animalName ?? this.animalName,
      stateId: stateId ?? this.stateId,
      avatarColorValue: avatarColorValue,
      pawCount: pawCount,
      isCurrentUser: isCurrentUser,
      isFounder: isFounder,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        id,
        memberNumber,
        realName,
        animalId,
        animalName,
        stateId,
        avatarColorValue,
        pawCount,
        isCurrentUser,
        isFounder,
      ];
}
