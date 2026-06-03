import '../../../core/mock/mock_data_store.dart';
import '../../member/domain/member.dart';
import '../domain/profile_repository.dart';

class MockProfileRepository implements ProfileRepository {
  MockProfileRepository(this._store);

  final MockDataStore _store;

  @override
  Future<Member> getCurrentMember() async {
    await _store.ensureInitialized();
    return _store.currentUser;
  }

  @override
  Future<bool> hasName() async {
    await _store.ensureInitialized();
    return _store.hasName;
  }

  @override
  Future<Member> updateName(String name) async {
    await _store.ensureInitialized();
    return _store.setName(name);
  }

  @override
  Future<Member> updateState(String stateId) async {
    await _store.ensureInitialized();
    return _store.setState(stateId);
  }

  @override
  Future<Member> updateAnimal({
    required String animalId,
    required String animalName,
  }) async {
    await _store.ensureInitialized();
    return _store.setAnimal(animalId: animalId, animalName: animalName);
  }
}
