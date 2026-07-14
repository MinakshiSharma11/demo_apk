import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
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
  Uint8List? _avatarBytes;

  final ImagePicker _imagePicker = ImagePicker();

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  String get displayName => _currentUser?.fullName ?? 'Guest User';
  String get initials => Formatters.initials(displayName);

  /// The user's profile photo, picked from their gallery, as raw bytes.
  /// Null until they've chosen one.
  ///
  /// Stored as [Uint8List] (via `XFile.readAsBytes()`) rather than a
  /// `dart:io File` so this works unchanged on mobile, web, and desktop —
  /// `dart:io` isn't available on Flutter Web.
  ///
  /// Phase-1 note: lives in memory only, tied to this session - it resets
  /// on [logout]/[login] rather than following a specific user, since
  /// [UserModel] is an immutable `const` object today. Once there's a
  /// backend to upload the photo to, replace this with a URL field on
  /// [UserModel] instead (upload on pick, store the returned URL, load via
  /// `NetworkImage`).
  Uint8List? get avatarBytes => _avatarBytes;

  /// Attempts to log in. Returns `null` on success, or an error message to
  /// show the user on failure.
  String? login(String username, String password) {
    final user = DummyData.findUser(username, password);
    if (user == null) {
      return 'Invalid username or password. Try the demo credentials below.';
    }
    _currentUser = user;
    _avatarBytes = null;
    notifyListeners();
    return null;
  }

  /// Used by the Face ID / Fingerprint demo buttons, which skip credential
  /// entry entirely.
  void loginAsGuest() {
    _currentUser = DummyData.users.first;
    _avatarBytes = null;
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    _avatarBytes = null;
    notifyListeners();
  }

  /// Opens the photo gallery so the user can pick a new profile photo.
  ///
  /// Returns `null` on success (including if the user simply cancels).
  /// Returns a user-facing error message if the gallery couldn't be opened
  /// (e.g. permission denied) - callers can show that directly without
  /// needing their own try/catch.
  Future<String?> pickAvatar() async {
    try {
      final XFile? photo = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        imageQuality: 85,
      );
      if (photo == null) return null; // user backed out - not an error
      _avatarBytes = await photo.readAsBytes();
      notifyListeners();
      return null;
    } catch (e) {
      return "Couldn't open your photos. Check that Northbridge has photo "
          "library permission in your device Settings.";
    }
  }

  void clearAvatar() {
    if (_avatarBytes == null) return;
    _avatarBytes = null;
    notifyListeners();
  }
}