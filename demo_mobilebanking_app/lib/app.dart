import 'package:flutter/material.dart';
import 'core/constants/app_constants.dart';
import 'core/state/change_notifier_provider.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/bank_data_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/splash/splash_screen.dart';
import 'providers/dashboard_provider.dart';

/// Root widget: wires up the app's three global providers (theme, auth,
/// bank data) and builds the [MaterialApp] with both light and dark themes
/// registered, switching between them via [ThemeProvider].
class DemoApp extends StatefulWidget {
  const DemoApp({super.key});

  @override
  State<DemoApp> createState() => _DemoAppState();
}

class _DemoAppState extends State<DemoApp> {
  final _themeProvider = ThemeProvider();
  final _authProvider = AuthProvider();
  final _bankDataProvider = BankDataProvider();
  final _dashboardProvider = DashboardProvider();

  @override
  void dispose() {
    _themeProvider.dispose();
    _authProvider.dispose();
    _bankDataProvider.dispose();
    _dashboardProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ThemeProvider>(
      notifier: _themeProvider,
      child: ChangeNotifierProvider<AuthProvider>(
        notifier: _authProvider,
        child: ChangeNotifierProvider<BankDataProvider>(
          notifier: _bankDataProvider,
            child: ChangeNotifierProvider<DashboardProvider>(
              notifier: _dashboardProvider,
              child: AnimatedBuilder(
                animation: _themeProvider,
                builder: (context, _) {
                  return MaterialApp(
                    title: AppConstants.appName,
                    debugShowCheckedModeBanner: false,
                    theme: AppTheme.light,
                    darkTheme: AppTheme.dark,
                    themeMode: _themeProvider.themeMode,
                    home: const SplashScreen(),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
