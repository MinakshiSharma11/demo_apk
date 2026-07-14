import 'package:flutter/widgets.dart';

/// Corner radii used everywhere - change once here to restyle the whole app.
class AppRadius {
  AppRadius._();

  static const double sm = 8;
  static const double md = 12;
  static const double lg = 20;
  static const double full = 999;
}

/// Spacing scale used for padding, margins and gaps across every screen.
class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  /// Standard horizontal/vertical padding applied to every scrollable screen.
  static const double screenPadding = 20;

  /// Vertical gap reserved below the last item of a screen so content never
  /// hides behind the (fixed) bottom navigation bar.
  static const double bottomSafeGap = 100;

  static const double fieldGap = 16;
}

/// Font sizes - centralized so typography can be tuned app-wide from one file.
class AppFontSize {
  AppFontSize._();

  static const double h1 = 26;
  static const double h2 = 20;
  static const double h3 = 16;
  static const double body = 15;
  static const double bodySmall = 14;
  static const double caption = 12;
  static const double button = 15;
  static const double balance = 32;
}

/// Component sizing tokens (cards, inputs, avatars, icons...).
///
/// Keeping these in one place means resizing every card, button or avatar in
/// the app is a one-line change here instead of hunting through screens.
class AppDimensions {
  AppDimensions._();

  static const double inputHeight = 50;
  static const double iconButtonSize = 40;
  static const double quickActionIconSize = 50;
  static const double avatarSize = 52;
  static const double avatarSizeLarge = 64;

  /// Cap on how wide a card / content column is allowed to grow on large
  /// screens (tablets, desktop) so the layout doesn't stretch awkwardly.
  static const double maxContentWidth = 480;

  static const EdgeInsets cardPadding = EdgeInsets.all(16);
  static const EdgeInsets cardPaddingLarge = EdgeInsets.all(22);
}
