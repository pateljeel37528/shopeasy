import 'package:flutter/foundation.dart';

class AuthProvider with ChangeNotifier {
  bool _isAuthenticated = false;
  String _userName = '';
  String _userEmail = '';

  // In-memory user store: email -> {password, name}
  final Map<String, Map<String, String>> _registeredUsers = {
    // Pre-seeded test account so login works even after hot restart
    'test@shopeasy.com': {'password': '123456', 'name': 'Test User'},
  };

  bool get isAuthenticated => _isAuthenticated;
  String get userName => _userName;
  String get userEmail => _userEmail;

  /// Returns null on success, or an error message string on failure.
  String? login(String email, String password) {
    final normalizedEmail = email.trim().toLowerCase();

    if (!_registeredUsers.containsKey(normalizedEmail)) {
      return 'No account found with this email. Please create an account first.';
    }

    if (_registeredUsers[normalizedEmail]!['password'] != password) {
      return 'Incorrect password. Please try again.';
    }

    _isAuthenticated = true;
    _userEmail = normalizedEmail;
    _userName = _registeredUsers[normalizedEmail]!['name'] ?? 'User';
    notifyListeners();
    return null; // success
  }

  /// Returns null on success, or an error message string on failure.
  String? register(String email, String password, String name) {
    final normalizedEmail = email.trim().toLowerCase();

    if (normalizedEmail.isEmpty || password.isEmpty) {
      return 'Please fill in all fields.';
    }

    if (password.length < 6) {
      return 'Password must be at least 6 characters.';
    }

    if (_registeredUsers.containsKey(normalizedEmail)) {
      return 'An account with this email already exists. Please sign in.';
    }

    _registeredUsers[normalizedEmail] = {
      'password': password,
      'name': name.isEmpty ? 'User' : name,
    };

    // Do NOT auto-login after registration; user must sign in manually.
    return null; // success
  }

  void updateUserName(String newName) {
    if (newName.trim().isEmpty) return;
    _userName = newName.trim();
    if (_userEmail.isNotEmpty && _registeredUsers.containsKey(_userEmail)) {
      _registeredUsers[_userEmail]!['name'] = _userName;
    }
    notifyListeners();
  }

  void logout() {
    _isAuthenticated = false;
    _userName = '';
    _userEmail = '';
    notifyListeners();
  }
}
