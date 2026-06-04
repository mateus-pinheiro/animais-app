import 'package:flutter/foundation.dart';

/// Resolves the local API base URL per platform, and carries the dev OTP login
/// used to bootstrap a session automatically (see [ApiSession]).
///
/// - Web / iOS simulator / desktop reach the host directly via `localhost`.
/// - The Android emulator reaches the host loopback via the special `10.0.2.2`.
///
/// Override at build time with `--dart-define=API_BASE_URL=...`.
abstract final class ApiConfig {
  static const String _override =
      String.fromEnvironment('API_BASE_URL');

  static const int port = 8080;

  static String get baseUrl {
    if (_override.isNotEmpty) return _override;
    if (kIsWeb) return 'http://localhost:$port';
    // defaultTargetPlatform is safe to read on non-web platforms.
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:$port';
    }
    return 'http://localhost:$port';
  }

  /// Dev bootstrap identity: the seeded founder (#001). The app has no login
  /// gate before the main shell, so in API mode we sign in as the founder using
  /// the fixed dev OTP — mirroring the mock's "current user is the founder".
  ///
  /// TODO: replace this auto-login once the app grows a real auth gate.
  static const String devFounderPhone = '+5511999990001';
  static const String devOtp = '000000';
}
