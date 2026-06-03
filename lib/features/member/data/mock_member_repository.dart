import '../../../core/mock/mock_data_store.dart';
import '../domain/member.dart';
import '../domain/member_repository.dart';

class MockMemberRepository implements MemberRepository {
  MockMemberRepository(this._store);

  final MockDataStore _store;

  @override
  Future<List<Member>> getMembers() async {
    await _store.ensureInitialized();
    return _store.members;
  }

  @override
  Future<Member?> getMember(String id) async {
    await _store.ensureInitialized();
    for (final Member m in _store.members) {
      if (m.id == id) return m;
    }
    return null;
  }
}
