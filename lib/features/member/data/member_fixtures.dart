import '../domain/member.dart';

/// Seed roster for the mock. ~9 members, names lifted from the mockups.
/// The founder (#001) is the current user.
abstract final class MemberFixtures {
  // Avatar tints map to the brand accent palette (ARGB ints).
  static const int _vermelhao = 0xFFE23A18;
  static const int _amarelo = 0xFFF4B000;
  static const int _rosa = 0xFFE11A6E;
  static const int _verde = 0xFF12894A;
  static const int _azul = 0xFF1C72B8;

  static List<Member> build() => <Member>[
        const Member(
          id: 'm001',
          memberNumber: 1,
          realName: 'Matheus Alves',
          animalId: 'lontra',
          animalName: 'Lontra',
          stateId: 'na-manada',
          avatarColorValue: _vermelhao,
          pawCount: 41,
          isCurrentUser: true,
          isFounder: true,
        ),
        const Member(
          id: 'm002',
          memberNumber: 2,
          realName: 'Mateus França',
          animalId: 'dylon',
          animalName: 'Dylon',
          stateId: 'lascado',
          avatarColorValue: _amarelo,
          pawCount: 14,
        ),
        const Member(
          id: 'm003',
          memberNumber: 3,
          realName: 'Faene',
          animalId: 'animala',
          animalName: 'Animala',
          stateId: 'no-cio',
          avatarColorValue: _rosa,
          pawCount: 23,
        ),
        const Member(
          id: 'm004',
          memberNumber: 4,
          realName: 'Alessandro',
          animalId: 'animalzin',
          animalName: 'Animalzin',
          stateId: 'hibernando',
          avatarColorValue: _verde,
          pawCount: 8,
        ),
        const Member(
          id: 'm005',
          memberNumber: 5,
          realName: 'Bruno Sato',
          animalId: 'ferrugem',
          animalName: 'Ferrugem',
          stateId: 'na-tocaia',
          avatarColorValue: _azul,
          pawCount: 9,
        ),
        const Member(
          id: 'm006',
          memberNumber: 6,
          realName: 'Carlos Mendes',
          animalId: 'capivara',
          animalName: 'Capivara',
          stateId: 'moscando',
          avatarColorValue: _vermelhao,
          pawCount: 5,
        ),
        const Member(
          id: 'm007',
          memberNumber: 7,
          realName: 'Júlia Reis',
          animalId: 'onca',
          animalName: 'Onça',
          stateId: 'predador',
          avatarColorValue: _rosa,
          pawCount: 31,
        ),
        const Member(
          id: 'm008',
          memberNumber: 8,
          realName: 'Pedro Lima',
          animalId: 'jararaca',
          animalName: 'Jararaca',
          stateId: 'com-sangue-no-zoio',
          avatarColorValue: _verde,
          pawCount: 17,
        ),
        const Member(
          id: 'm009',
          memberNumber: 9,
          realName: 'Marina Costa',
          animalId: 'gatao',
          animalName: 'Gatão',
          stateId: 'faminto',
          avatarColorValue: _azul,
          pawCount: 12,
        ),
      ];
}
