import 'package:flutter/material.dart';
import 'app_dimensions.dart';

/// Every reusable text style in the app. Colors are intentionally left out
/// (or overridden with `.copyWith`) so the same style works in both light
/// and dark mode - screens supply the color from `context.colors`.
class AppTextStyles {
  AppTextStyles._();

  static const TextStyle h1 = TextStyle(
    fontSize: AppFontSize.h1,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
  );

  static const TextStyle h2 = TextStyle(
    fontSize: AppFontSize.h2,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
  );

  static const TextStyle h3 = TextStyle(
    fontSize: AppFontSize.h3,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle body = TextStyle(
    fontSize: AppFontSize.body,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: AppFontSize.bodySmall,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle caption = TextStyle(
    fontSize: AppFontSize.caption,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle button = TextStyle(
    fontSize: AppFontSize.button,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle balanceAmount = TextStyle(
    fontSize: AppFontSize.balance,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.4,
  );

  static const TextStyle chip = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.4,
  );
}
