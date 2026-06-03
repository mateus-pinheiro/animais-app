import 'animal.dart';
import 'animal_state.dart';

/// Source of the static catalogs: the animals you can claim and the moods you
/// can carry. Backed by seed assets today; swappable for an API later.
abstract interface class CatalogRepository {
  Future<List<Animal>> getAnimals();
  Future<List<AnimalState>> getStates();
}
