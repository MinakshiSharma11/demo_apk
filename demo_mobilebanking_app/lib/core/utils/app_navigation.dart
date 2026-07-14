import 'package:flutter/material.dart';
import '../../providers/auth_provider.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/main_shell.dart';
import '../state/change_notifier_provider.dart';

/// Centralizes the two cross-cutting navigation actions used from multiple
/// screens (login success and logout), so the logic lives in exactly one
/// place instead of being copy-pasted into every screen that needs it.
class AppNavigation {
  AppNavigation._();

  static void onLoginSuccess(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainShell()),
    );
  }

  static void logout(BuildContext context) {
    final auth = ChangeNotifierProvider.of<AuthProvider>(context, listen: false);
    auth.logout();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }
}
