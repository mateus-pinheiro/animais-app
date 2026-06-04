import '../../../core/network/api_client.dart';
import '../../../core/network/api_session.dart';
import '../../member/data/member_models.dart';
import '../../member/domain/member.dart';
import '../domain/profile_repository.dart';

/// [ProfileRepository] backed by the local API (`/me`, `/me/state`, etc.).
class ApiProfileRepository implements ProfileRepository {
  ApiProfileRepository(this._client, this._session);

  final ApiClient _client;
  final ApiSession _session;

  Future<Member> _me() async {
    final String token = await _session.ensureToken();
    final dynamic data = await _client.get('/me', bearer: token);
    return MemberModels.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<Member> getCurrentMember() => _me();

  @override
  Future<bool> hasName() async {
    final String token = await _session.ensureToken();
    final dynamic data = await _client.get('/me', bearer: token);
    return (data as Map<String, dynamic>)['has_name'] as bool? ?? false;
  }

  @override
  Future<Member> updateName(String name) async {
    final String token = await _session.ensureToken();
    final dynamic data = await _client.patch(
      '/me',
      body: <String, dynamic>{'real_name': name},
      bearer: token,
    );
    return MemberModels.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<Member> updateState(String stateId) async {
    final String token = await _session.ensureToken();
    final dynamic data = await _client.put(
      '/me/state',
      body: <String, dynamic>{'state_id': stateId},
      bearer: token,
    );
    return MemberModels.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<Member> updateAnimal({
    required String animalId,
    required String animalName,
  }) async {
    final String token = await _session.ensureToken();
    final dynamic data = await _client.patch(
      '/me',
      body: <String, dynamic>{
        'animal_id': animalId,
        'animal_name': animalName,
      },
      bearer: token,
    );
    return MemberModels.fromJson(data as Map<String, dynamic>);
  }
}
