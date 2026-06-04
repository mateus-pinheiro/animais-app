import '../../../core/network/api_client.dart';
import '../domain/animal.dart';
import '../domain/animal_state.dart';
import '../domain/catalog_repository.dart';
import 'catalog_models.dart';

/// [CatalogRepository] backed by the local API (`GET /animals`, `GET /states`).
class ApiCatalogRepository implements CatalogRepository {
  ApiCatalogRepository(this._client);

  final ApiClient _client;

  @override
  Future<List<Animal>> getAnimals() async {
    final dynamic data = await _client.get('/animals');
    return (data as List<dynamic>)
        .map((dynamic e) => CatalogModels.animalFromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<AnimalState>> getStates() async {
    final dynamic data = await _client.get('/states');
    return (data as List<dynamic>)
        .map((dynamic e) => CatalogModels.stateFromJson(e as Map<String, dynamic>))
        .toList();
  }
}
