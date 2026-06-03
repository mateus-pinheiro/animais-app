import 'invite.dart';

/// Resolves invite tokens and tracks the current user's invite allowance.
abstract interface class InviteRepository {
  /// Resolve an invite link into its current [Invite] (and [InviteStatus]).
  Future<Invite> getInvite(String token);

  /// How many invites the current user has left to give. A founder may have
  /// effectively unlimited invites — see [hasUnlimitedInvites].
  Future<int> remainingInvites();

  Future<bool> hasUnlimitedInvites();

  /// Spend one invite (mock: decrements the counter).
  Future<int> spendInvite();
}
