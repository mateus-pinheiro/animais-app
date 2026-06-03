import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../../features/catalog/data/catalog_models.dart';
import '../../features/catalog/domain/animal.dart';
import '../../features/catalog/domain/animal_state.dart';
import '../../features/member/data/member_fixtures.dart';
import '../../features/member/domain/member.dart';

/// In-memory backing store shared by every Mock repository, so mutations made
/// in one feature (e.g. changing your estado animal) are visible everywhere.
///
/// This is the single seam to replace when wiring a real backend: the Mock
/// repos read/write here; the API repos would hit the network instead.
class MockDataStore {
  MockDataStore();

  final List<Animal> _animals = <Animal>[];
  final List<AnimalState> _states = <AnimalState>[];
  List<Member> _members = <Member>[];

  final String _currentUserId = 'm001';
  bool _hasName = false;
  int _remainingInvites = 2;
  final bool _unlimitedInvites = true; // founder
  bool _initialized = false;

  bool get isInitialized => _initialized;

  Future<void> ensureInitialized() async {
    if (_initialized) return;

    final String animalsRaw =
        await rootBundle.loadString('assets/seeds/animals-seed.json');
    final String statesRaw =
        await rootBundle.loadString('assets/seeds/states-seed.json');

    _animals
      ..clear()
      ..addAll((jsonDecode(animalsRaw) as List<dynamic>)
          .map((dynamic e) => CatalogModels.animalFromJson(e as Map<String, dynamic>)));
    _states
      ..clear()
      ..addAll((jsonDecode(statesRaw) as List<dynamic>)
          .map((dynamic e) => CatalogModels.stateFromJson(e as Map<String, dynamic>)))
      ..sort((AnimalState a, AnimalState b) => a.sortOrder.compareTo(b.sortOrder));

    _members = MemberFixtures.build();
    _initialized = true;
  }

  // --- Catalog ---
  List<Animal> get animals => List<Animal>.unmodifiable(_animals);
  List<AnimalState> get states => List<AnimalState>.unmodifiable(_states);

  // --- Members ---
  List<Member> get members => List<Member>.unmodifiable(_members);

  Member get currentUser =>
      _members.firstWhere((Member m) => m.id == _currentUserId);

  // --- Profile mutations ---
  bool get hasName => _hasName;

  Member setName(String name) {
    _hasName = true;
    return _mutateCurrent((Member m) => m.copyWith(realName: name));
  }

  Member setState(String stateId) =>
      _mutateCurrent((Member m) => m.copyWith(stateId: stateId));

  Member setAnimal({required String animalId, required String animalName}) =>
      _mutateCurrent((Member m) => m.copyWith(animalId: animalId, animalName: animalName));

  Member _mutateCurrent(Member Function(Member) update) {
    final int i = _members.indexWhere((Member m) => m.id == _currentUserId);
    final Member updated = update(_members[i]);
    _members = List<Member>.from(_members)..[i] = updated;
    return updated;
  }

  // --- Invites ---
  int get remainingInvites => _remainingInvites;
  bool get unlimitedInvites => _unlimitedInvites;

  int spendInvite() {
    if (!_unlimitedInvites && _remainingInvites > 0) _remainingInvites--;
    return _remainingInvites;
  }
}
