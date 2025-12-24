class AuthService {
  Future<bool> signIn(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return true;
  }

  Future<bool> signUp(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return true;
  }
}
