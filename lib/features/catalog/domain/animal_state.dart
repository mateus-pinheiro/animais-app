import 'package:equatable/equatable.dart';

/// An "estado animal" — the debochado mood tag a member carries in the list.
class AnimalState extends Equatable {
  const AnimalState({
    required this.id,
    required this.name,
    required this.icon,
    required this.sortOrder,
  });

  final String id;
  final String name;
  final String icon;
  final int sortOrder;

  @override
  List<Object?> get props => <Object?>[id, name, icon, sortOrder];
}
