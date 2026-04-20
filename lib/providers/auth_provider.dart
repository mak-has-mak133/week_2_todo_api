import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider() {
    checkIfPasswordExists();
  }

  bool _isLoggedIn = false;
  bool _hasPassword = false;
  bool _isLoading = true;

  bool get isLoggedIn => _isLoggedIn;

  bool get hasPassword => _hasPassword;

  bool get isLoading => _isLoading;

  Future<void> checkIfPasswordExists() async {
    final prefs = await SharedPreferences.getInstance();
    final savedPassword = prefs.getString('password');

    _hasPassword = savedPassword != null && savedPassword.isNotEmpty;
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> register(String password) async {
    if (password.isEmpty) return false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('password', password);
    _hasPassword = true;
    _isLoggedIn = true;
    notifyListeners();
    return true;
  }

  Future<bool> login(String password) async {
    final prefs = await SharedPreferences.getInstance();
    final savedPassword = prefs.getString('password');
    if (savedPassword == password) {
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}
