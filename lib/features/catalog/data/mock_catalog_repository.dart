import '../../../core/mock/mock_data_store.dart';
import '../domain/animal.dart';
import '../domain/animal_state.dart';
import '../domain/catalog_repository.dart';

class MockCatalogRepository implements CatalogRepository {
  MockCatalogRepository(this._store);

  final MockDataStore _store;

  @override
  Future<List<Animal>> getAnimals() async {
    await _store.ensureInitialized();
    return _store.animals;
  }

  @override
  Future<List<AnimalState>> getStates() async {
    await _store.ensureInitialized();
    return _store.states;
  }
}
