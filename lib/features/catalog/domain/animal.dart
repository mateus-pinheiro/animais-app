import 'package:equatable/equatable.dart';

/// A bicho available in the club: a real animal or a codename. Membership is
/// open to any animal, so this list is intentionally broad.
class Animal extends Equatable {
  const Animal({
    required this.id,
    required this.name,
    this.icon,
    this.maxCapacity,
  });

  final String id;
  final String name;

  /// Emoji glyph, when the animal maps to one. Codenames have none.
  final String? icon;

  /// Optional cap on how many members may claim this animal. `null` = no cap.
  final int? maxCapacity;

  @override
  List<Object?> get props => <Object?>[id, name, icon, maxCapacity];
}
