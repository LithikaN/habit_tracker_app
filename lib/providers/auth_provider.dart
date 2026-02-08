import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  bool _isAuthenticated = false;
  String _currentUser = ""; 
  String _currentEmail = "";

  bool get isAuthenticated => _isAuthenticated;
  String get currentUser => _currentUser;
  String get currentEmail => _currentEmail;

  // New logic for dynamic rank based on streak
  String getRank(int maxStreak) {
    if (maxStreak >= 30) return "Legendary Operative";
    if (maxStreak >= 15) return "Veteran Elite";
    if (maxStreak >= 7) return "Specialist";
    if (maxStreak >= 3) return "Recruit";
    return "Initiate";
  }

  void login(String name, String email, String password) {
    _currentUser = name;
    _currentEmail = email;
    _isAuthenticated = true;
    notifyListeners();
  }

  void signup(String name, String email, String password) {
    _currentUser = name;
    _currentEmail = email;
    _isAuthenticated = true;
    notifyListeners();
  }

  void logout() {
    _isAuthenticated = false;
    _currentUser = "";
    _currentEmail = "";
    notifyListeners();
  }
}