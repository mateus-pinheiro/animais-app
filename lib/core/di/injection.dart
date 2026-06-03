import 'package:get_it/get_it.dart';

import '../../features/auth/data/mock_auth_repository.dart';
import '../../features/auth/domain/auth_repository.dart';
import '../../features/catalog/data/mock_catalog_repository.dart';
import '../../features/catalog/domain/catalog_repository.dart';
import '../../features/invite/data/mock_invite_repository.dart';
import '../../features/invite/domain/invite_repository.dart';
import '../../features/member/data/mock_member_repository.dart';
import '../../features/member/domain/member_repository.dart';
import '../../features/profile/data/mock_profile_repository.dart';
import '../../features/profile/domain/profile_repository.dart';
import '../mock/mock_data_store.dart';

final GetIt getIt = GetIt.instance;

/// Wires the dependency graph. Today every repository binds to its Mock impl;
/// swapping in a real API is a one-line change per binding here.
void configureDependencies() {
  // Shared in-memory backend for all mocks.
  getIt.registerLazySingleton<MockDataStore>(MockDataStore.new);

  getIt.registerLazySingleton<CatalogRepository>(
    () => MockCatalogRepository(getIt<MockDataStore>()),
  );
  getIt.registerLazySingleton<MemberRepository>(
    () => MockMemberRepository(getIt<MockDataStore>()),
  );
  getIt.registerLazySingleton<ProfileRepository>(
    () => MockProfileRepository(getIt<MockDataStore>()),
  );
  getIt.registerLazySingleton<InviteRepository>(
    () => MockInviteRepository(getIt<MockDataStore>()),
  );
  getIt.registerLazySingleton<AuthRepository>(MockAuthRepository.new);
}
