import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = true;
  String _userName = 'Juanita Nguyen';
  String _userEmail = 'somenail@mail.com';

  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  String get userEmail => _userEmail;

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }

  void login(String name, String email) {
    _userName = name;
    _userEmail = email;
    _isLoggedIn = true;
    notifyListeners();
  }
}
