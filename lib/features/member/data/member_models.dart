import '../domain/member.dart';

/// JSON mapper for the API's member shape. Kept in the data layer so the
/// domain [Member] stays free of serialization concerns.
abstract final class MemberModels {
  static Member fromJson(Map<String, dynamic> json) => Member(
        id: json['id'] as String,
        memberNumber: json['member_number'] as int,
        realName: json['real_name'] as String? ?? '',
        animalId: json['animal_id'] as String,
        animalName: json['animal_name'] as String,
        stateId: json['state_id'] as String,
        avatarColorValue: json['avatar_color_value'] as int,
        pawCount: json['paw_count'] as int? ?? 0,
        isCurrentUser: json['is_current_user'] as bool? ?? false,
        isFounder: json['is_founder'] as bool? ?? false,
      );
}
