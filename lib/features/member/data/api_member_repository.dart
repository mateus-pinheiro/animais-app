import '../../../core/network/api_client.dart';
import '../../../core/network/api_session.dart';
import '../domain/member.dart';
import '../domain/member_repository.dart';
import 'member_models.dart';

/// [MemberRepository] backed by the local API (`GET /members`).
class ApiMemberRepository implements MemberRepository {
  ApiMemberRepository(this._client, this._session);

  final ApiClient _client;
  final ApiSession _session;

  @override
  Future<List<Member>> getMembers() async {
    final String token = await _session.ensureToken();
    final dynamic data = await _client.get('/members', bearer: token);
    return (data as List<dynamic>)
        .map((dynamic e) => MemberModels.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Member?> getMember(String id) async {
    final List<Member> members = await getMembers();
    for (final Member m in members) {
      if (m.id == id) return m;
    }
    return null;
  }
}
