/// Phone + OTP authentication (mock).
///
/// The social buttons in the mockups are intentionally ignored: auth here is
/// phone-number + one-time code. In the mock, any phone works and any 4–6
/// digit code validates.
abstract interface class AuthRepository {
  bool get isAuthenticated;

  /// Request an OTP for [phone]. Mock: always succeeds.
  Future<void> requestOtp(String phone);

  /// Verify [code] for [phone]. Mock: any 4–6 digit code passes.
  Future<bool> verifyOtp({required String phone, required String code});

  void signOut();
}
