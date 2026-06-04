import 'package:get_it/get_it.dart';

import '../../features/auth/data/api_auth_repository.dart';
import '../../features/auth/data/mock_auth_repository.dart';
import '../../features/auth/domain/auth_repository.dart';
import '../../features/catalog/data/api_catalog_repository.dart';
import '../../features/catalog/data/mock_catalog_repository.dart';
import '../../features/catalog/domain/catalog_repository.dart';
import '../../features/invite/data/api_invite_repository.dart';
import '../../features/invite/data/mock_invite_repository.dart';
import '../../features/invite/domain/invite_repository.dart';
import '../../features/member/data/api_member_repository.dart';
import '../../features/member/data/mock_member_repository.dart';
import '../../features/member/domain/member_repository.dart';
import '../../features/profile/data/api_profile_repository.dart';
import '../../features/profile/data/mock_profile_repository.dart';
import '../../features/profile/domain/profile_repository.dart';
import '../mock/mock_data_store.dart';
import '../network/api_client.dart';
import '../network/api_session.dart';

final GetIt getIt = GetIt.instance;

/// Toggle the data source at build time:
///   flutter run --dart-define=USE_API=true
/// Defaults to the in-memory mocks so the app always runs offline.
const bool useApi = bool.fromEnvironment('USE_API');

/// Wires the dependency graph. Each repository binds to either its Mock impl
/// (default) or its API impl, selected by [useApi]. Both impls satisfy the same
/// interface, so the rest of the app is unaware of the swap.
void configureDependencies() {
  if (useApi) {
    _configureApi();
  } else {
    _configureMocks();
  }
}

void _configureMocks() {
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

void _configureApi() {
  // Shared HTTP client + session token across every API repository.
  getIt
    ..registerLazySingleton<ApiClient>(ApiClient.new)
    ..registerLazySingleton<ApiSession>(() => ApiSession(getIt<ApiClient>()));

  getIt.registerLazySingleton<CatalogRepository>(
    () => ApiCatalogRepository(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<MemberRepository>(
    () => ApiMemberRepository(getIt<ApiClient>(), getIt<ApiSession>()),
  );
  getIt.registerLazySingleton<ProfileRepository>(
    () => ApiProfileRepository(getIt<ApiClient>(), getIt<ApiSession>()),
  );
  getIt.registerLazySingleton<InviteRepository>(
    () => ApiInviteRepository(getIt<ApiClient>(), getIt<ApiSession>()),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => ApiAuthRepository(getIt<ApiClient>(), getIt<ApiSession>()),
  );
}
