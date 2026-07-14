import 'package:flutter/material.dart';
import '../core/utils/formatters.dart';
import '../data/dummy_data.dart';
import '../models/user_model.dart';

/// Holds the currently signed-in user and exposes login/logout actions.
///
/// Credentials are checked against [DummyData.findUser] - swap that method's
/// implementation for a real API call later and nothing else in the app
/// needs to change.
class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  String get displayName => _currentUser?.fullName ?? 'Guest User';
  String get initials => Formatters.initials(displayName);

  /// Attempts to log in. Returns `null` on success, or an error message to
  /// show the user on failure.
  String? login(String username, String password) {
    final user = DummyData.findUser(username, password);
    if (user == null) {
      return 'Invalid username or password. Try the demo credentials below.';
    }
    _currentUser = user;
    notifyListeners();
    return null;
  }

  /// Used by the Face ID / Fingerprint demo buttons, which skip credential
  /// entry entirely.
  void loginAsGuest() {
    _currentUser = DummyData.users.first;
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
