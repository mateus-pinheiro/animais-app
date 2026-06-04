import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/api_session.dart';
import '../domain/invite.dart';
import '../domain/invite_repository.dart';

/// [InviteRepository] backed by the local API (`GET /invites/:token`,
/// `GET /me/invites`).
class ApiInviteRepository implements InviteRepository {
  ApiInviteRepository(this._client, this._session);

  final ApiClient _client;
  final ApiSession _session;

  @override
  Future<Invite> getInvite(String token) async {
    try {
      final dynamic data = await _client.get('/invites/$token');
      final Map<String, dynamic> json = data as Map<String, dynamic>;
      return Invite(
        token: json['token'] as String,
        status: _statusFrom(json['status'] as String?),
        inviterName: json['inviter_name'] as String? ?? '',
        betAnimalId: json['bet_animal_id'] as String? ?? '',
        betAnimalName: json['bet_animal_name'] as String? ?? '',
        justification: json['justification'] as String? ?? '',
        looseCount: json['loose_count'] as int? ?? 0,
      );
    } on ApiException catch (e) {
      // A missing token resolves to the "invalid" edge state.
      if (e.isNotFound) {
        return Invite(
          token: token,
          status: InviteStatus.invalid,
          inviterName: '',
          betAnimalId: '',
          betAnimalName: '',
          justification: '',
          looseCount: 0,
        );
      }
      rethrow;
    }
  }

  @override
  Future<int> remainingInvites() async {
    final Map<String, dynamic> data = await _myInvites();
    return data['remaining'] as int? ?? 0;
  }

  @override
  Future<bool> hasUnlimitedInvites() async {
    final Map<String, dynamic> data = await _myInvites();
    return data['unlimited'] as bool? ?? false;
  }

  @override
  Future<int> spendInvite() async {
    // The real "spend" is generating an invite (POST /invites), which the
    // current UI doesn't drive here. We just report the live remaining count.
    // TODO: wire this to POST /invites once the sheet collects a bet animal.
    return remainingInvites();
  }

  Future<Map<String, dynamic>> _myInvites() async {
    final String token = await _session.ensureToken();
    final dynamic data = await _client.get('/me/invites', bearer: token);
    return data as Map<String, dynamic>;
  }

  InviteStatus _statusFrom(String? raw) {
    switch (raw) {
      case 'pending':
        return InviteStatus.pending;
      case 'expired':
        return InviteStatus.expired;
      case 'used':
        return InviteStatus.used;
      default:
        return InviteStatus.invalid;
    }
  }
}
