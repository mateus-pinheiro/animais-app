import 'api_client.dart';
import 'api_config.dart';

/// Holds the JWT session token shared across all API repositories.
///
/// Since the app has no login gate before the main shell, [ensureToken] lazily
/// signs in as the seeded founder using the fixed dev OTP, so the first call to
/// any protected endpoint just works and the app shows the founder's data —
/// exactly like the mock. The invite flow can later [setToken] from a real
/// `join`/`verify` response.
class ApiSession {
  ApiSession(this._client);

  final ApiClient _client;
  String? _token;
  Future<String>? _inFlight;

  String? get token => _token;

  void setToken(String token) => _token = token;

  void clear() {
    _token = null;
    _inFlight = null;
  }

  /// Returns a valid token, performing the dev founder login on first use.
  /// Concurrent callers share a single in-flight login.
  Future<String> ensureToken() {
    final String? current = _token;
    if (current != null) return Future<String>.value(current);
    return _inFlight ??= _login();
  }

  Future<String> _login() async {
    try {
      final dynamic data = await _client.post(
        '/auth/otp/verify',
        body: <String, dynamic>{
          'phone': ApiConfig.devFounderPhone,
          'code': ApiConfig.devOtp,
        },
      );
      final String token = (data as Map<String, dynamic>)['token'] as String;
      _token = token;
      return token;
    } finally {
      _inFlight = null;
    }
  }
}
