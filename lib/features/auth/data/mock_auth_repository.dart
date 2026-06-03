import '../domain/auth_repository.dart';

class MockAuthRepository implements AuthRepository {
  bool _authenticated = false;
  String? _pendingPhone;

  @override
  bool get isAuthenticated => _authenticated;

  @override
  Future<void> requestOtp(String phone) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    _pendingPhone = phone;
  }

  @override
  Future<bool> verifyOtp({required String phone, required String code}) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final bool valid = _pendingPhone == phone &&
        RegExp(r'^\d{4,6}$').hasMatch(code.trim());
    if (valid) _authenticated = true;
    return valid;
  }

  @override
  void signOut() {
    _authenticated = false;
    _pendingPhone = null;
  }
}
