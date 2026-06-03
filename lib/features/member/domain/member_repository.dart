import 'member.dart';

/// Read access to the whole bestiary roster.
abstract interface class MemberRepository {
  /// Every member, including the founder (#001).
  Future<List<Member>> getMembers();

  Future<Member?> getMember(String id);
}
