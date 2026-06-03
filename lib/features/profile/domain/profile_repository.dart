import '../../member/domain/member.dart';

/// The current user's own membership: read it, and mutate the bits the user
/// controls (their name and their estado animal).
abstract interface class ProfileRepository {
  Future<Member> getCurrentMember();

  /// Whether the current user has already set their real name (drives the
  /// blocking name dialog on first arrival).
  Future<bool> hasName();

  Future<Member> updateName(String name);

  Future<Member> updateState(String stateId);

  Future<Member> updateAnimal({required String animalId, required String animalName});
}
