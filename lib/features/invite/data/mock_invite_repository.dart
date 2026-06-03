import '../../../core/mock/mock_data_store.dart';
import '../domain/invite.dart';
import '../domain/invite_repository.dart';

class MockInviteRepository implements InviteRepository {
  MockInviteRepository(this._store);

  final MockDataStore _store;

  /// The invite the flow demoes (Lontrão betting you're a Jararaca).
  static const Invite _demoInvite = Invite(
    token: 'demo',
    status: InviteStatus.pending,
    inviterName: 'Lontrão',
    betAnimalId: 'jararaca',
    betAnimalName: 'Jararaca',
    justification: 'Porque você acorda mordendo.',
    looseCount: 23,
  );

  @override
  Future<Invite> getInvite(String token) async {
    await _store.ensureInitialized();
    // Resolve well-known tokens to their edge states for demoing the flow.
    final InviteStatus status = switch (token) {
      'expired' => InviteStatus.expired,
      'used' => InviteStatus.used,
      'member' => InviteStatus.alreadyMember,
      'invalid' => InviteStatus.invalid,
      _ => InviteStatus.pending,
    };
    return Invite(
      token: token,
      status: status,
      inviterName: _demoInvite.inviterName,
      betAnimalId: _demoInvite.betAnimalId,
      betAnimalName: _demoInvite.betAnimalName,
      justification: _demoInvite.justification,
      looseCount: _demoInvite.looseCount,
    );
  }

  @override
  Future<int> remainingInvites() async {
    await _store.ensureInitialized();
    return _store.remainingInvites;
  }

  @override
  Future<bool> hasUnlimitedInvites() async {
    await _store.ensureInitialized();
    return _store.unlimitedInvites;
  }

  @override
  Future<int> spendInvite() async {
    await _store.ensureInitialized();
    return _store.spendInvite();
  }
}
