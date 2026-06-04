import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/api_session.dart';
import '../domain/auth_repository.dart';

/// [AuthRepository] backed by the local API (`/auth/otp/request|verify`).
///
/// On a successful verify, the issued JWT is stored in the shared [ApiSession]
/// so every other API repository authenticates as the signed-in user.
class ApiAuthRepository implements AuthRepository {
  ApiAuthRepository(this._client, this._session);

  final ApiClient _client;
  final ApiSession _session;
  bool _authenticated = false;

  @override
  bool get isAuthenticated => _authenticated || _session.token != null;

  @override
  Future<void> requestOtp(String phone) async {
    await _client.post(
      '/auth/otp/request',
      body: <String, dynamic>{'phone': phone},
    );
  }

  @override
  Future<bool> verifyOtp({required String phone, required String code}) async {
    try {
      final dynamic data = await _client.post(
        '/auth/otp/verify',
        body: <String, dynamic>{'phone': phone, 'code': code},
      );
      final String token = (data as Map<String, dynamic>)['token'] as String;
      _session.setToken(token);
      _authenticated = true;
      return true;
    } on ApiException catch (e) {
      if (e.statusCode == 401) return false;
      rethrow;
    }
  }

  @override
  void signOut() {
    _authenticated = false;
    _session.clear();
  }
}
