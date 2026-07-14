/// App-wide constant values that aren't visual design tokens (those live in
/// core/theme instead). Centralized here so copy changes and timing tweaks
/// don't require hunting through screens.
class AppConstants {
  AppConstants._();

  static const String appName = 'Demo Bank';
  static const String appTagline = 'Banking, simplified.';
  static const String appVersion = 'v1.0.0 (Phase 1)';
  static const String supportPhone = '1800-000-0000';

  static const Duration splashDuration = Duration(milliseconds: 2200);
  static const Duration fakeNetworkDelay = Duration(milliseconds: 900);
  static const Duration biometricDelay = Duration(milliseconds: 1100);
  static const Duration toastDuration = Duration(milliseconds: 2200);
}
