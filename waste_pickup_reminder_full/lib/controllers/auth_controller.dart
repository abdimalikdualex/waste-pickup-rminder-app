import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthController extends ChangeNotifier {
  final AuthService _auth = AuthService();
  bool loading = false;

  Future<bool> signIn(String email, String password) async {
    loading = true;
    notifyListeners();
    final ok = await _auth.signIn(email, password);
    loading = false;
    notifyListeners();
    return ok;
  }
}
