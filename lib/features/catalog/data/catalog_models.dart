import '../domain/animal.dart';
import '../domain/animal_state.dart';

/// JSON mappers for the seed catalogs. Kept in the data layer so the domain
/// entities stay free of serialization concerns.
abstract final class CatalogModels {
  static Animal animalFromJson(Map<String, dynamic> json) => Animal(
        id: json['id'] as String,
        name: json['name'] as String,
        icon: json['icon'] as String?,
        maxCapacity: json['max_capacity'] as int?,
      );

  static AnimalState stateFromJson(Map<String, dynamic> json) => AnimalState(
        id: json['id'] as String,
        name: json['name'] as String,
        icon: json['icon'] as String,
        sortOrder: json['sort_order'] as int,
      );
}
