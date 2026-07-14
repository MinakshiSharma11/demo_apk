import 'package:flutter/material.dart';

/// Every color used in the app lives here, as a single [ThemeExtension].
///
/// This is the single source of truth for the color system - to restyle the
/// whole app (or add a new theme variant), edit the two palettes below
/// ([light] and [dark]). Screens and widgets never hardcode colors; they
/// always read from `context.colors`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color brandPrimary;
  final Color brandHover;
  final Color brandPressed;
  final Color brandSubtle;
  final Color brand25;

  final Color bgPrimary;
  final Color bgSecondary;
  final Color bgTertiary;
  final Color bgInverse;

  final Color borderDefault;
  final Color borderSubtle;
  final Color borderStrong;

  final Color surface0;
  final Color surface1;
  final Color surface2;
  final Color surface3;
  final Color surface4;

  final Color fgPrimary;
  final Color fgSecondary;
  final Color fgTertiary;
  final Color fgDisabled;
  final Color fgInverse;

  final Color successBg;
  final Color successFg;
  final Color successBorder;

  final Color errorBg;
  final Color errorFg;
  final Color errorBorder;

  final Color warningBg;
  final Color warningFg;
  final Color warningBorder;

  /// Gradient used for the home balance card and account-detail hero.
  final List<Color> balanceGradient;

  /// Gradient used for the splash screen background.
  final List<Color> splashGradient;

  const AppColors({
    required this.brandPrimary,
    required this.brandHover,
    required this.brandPressed,
    required this.brandSubtle,
    required this.brand25,
    required this.bgPrimary,
    required this.bgSecondary,
    required this.bgTertiary,
    required this.bgInverse,
    required this.borderDefault,
    required this.borderSubtle,
    required this.borderStrong,
    required this.surface0,
    required this.surface1,
    required this.surface2,
    required this.surface3,
    required this.surface4,
    required this.fgPrimary,
    required this.fgSecondary,
    required this.fgTertiary,
    required this.fgDisabled,
    required this.fgInverse,
    required this.successBg,
    required this.successFg,
    required this.successBorder,
    required this.errorBg,
    required this.errorFg,
    required this.errorBorder,
    required this.warningBg,
    required this.warningFg,
    required this.warningBorder,
    required this.balanceGradient,
    required this.splashGradient,
  });

  static const AppColors light = AppColors(
    brandPrimary: Color(0xFF2970FF),
    brandHover: Color(0xFF155EEF),
    brandPressed: Color(0xFF004EEB),
    brandSubtle: Color(0xFFD1E0FF),
    brand25: Color(0xFFF5F8FF),
    bgPrimary: Color(0xFFF2F4F7),
    bgSecondary: Color(0xFFEAECF0),
    bgTertiary: Color(0xFFD0D5DD),
    bgInverse: Color(0xFF101828),
    borderDefault: Color(0xFFD0D5DD),
    borderSubtle: Color(0xFFEAECF0),
    borderStrong: Color(0xFF98A2B3),
    surface0: Color(0xFFFFFFFF),
    surface1: Color(0xFFFCFCFD),
    surface2: Color(0xFFF9FAFB),
    surface3: Color(0xFFF2F4F7),
    surface4: Color(0xFFEAECF0),
    fgPrimary: Color(0xFF101828),
    fgSecondary: Color(0xFF344054),
    fgTertiary: Color(0xFF475467),
    fgDisabled: Color(0xFF667085),
    fgInverse: Color(0xFFFFFFFF),
    successBg: Color(0xFFECFDF3),
    successFg: Color(0xFF079455),
    successBorder: Color(0xFF75E0A7),
    errorBg: Color(0xFFFEF3F2),
    errorFg: Color(0xFFD92D20),
    errorBorder: Color(0xFFFDA29B),
    warningBg: Color(0xFFFFFAEB),
    warningFg: Color(0xFFDC6803),
    warningBorder: Color(0xFFFEC84B),
    balanceGradient: [Color(0xFF155EEF), Color(0xFF2970FF), Color(0xFF528BFF)],
    splashGradient: [Color(0xFF004EEB), Color(0xFF2970FF), Color(0xFF528BFF)],
  );

  static const AppColors dark = AppColors(
    brandPrimary: Color(0xFF528BFF),
    brandHover: Color(0xFF6B9AFF),
    brandPressed: Color(0xFF3D7AFF),
    brandSubtle: Color(0xFF1D2C4D),
    brand25: Color(0xFF16233D),
    bgPrimary: Color(0xFF0B0F19),
    bgSecondary: Color(0xFF101828),
    bgTertiary: Color(0xFF1D2939),
    bgInverse: Color(0xFFF2F4F7),
    borderDefault: Color(0xFF344054),
    borderSubtle: Color(0xFF1D2939),
    borderStrong: Color(0xFF475467),
    surface0: Color(0xFF151B28),
    surface1: Color(0xFF1A2231),
    surface2: Color(0xFF1D2939),
    surface3: Color(0xFF232B3B),
    surface4: Color(0xFF2A3344),
    fgPrimary: Color(0xFFF2F4F7),
    fgSecondary: Color(0xFFD0D5DD),
    fgTertiary: Color(0xFF98A2B3),
    fgDisabled: Color(0xFF667085),
    fgInverse: Color(0xFF101828),
    successBg: Color(0xFF13291F),
    successFg: Color(0xFF3CCB83),
    successBorder: Color(0xFF1F5C3D),
    errorBg: Color(0xFF2C1615),
    errorFg: Color(0xFFF97066),
    errorBorder: Color(0xFF6E2A25),
    warningBg: Color(0xFF2E2410),
    warningFg: Color(0xFFFDB022),
    warningBorder: Color(0xFF6E4E14),
    balanceGradient: [Color(0xFF12306E), Color(0xFF1B4FCC), Color(0xFF3D6FE0)],
    splashGradient: [Color(0xFF061635), Color(0xFF12306E), Color(0xFF1B4FCC)],
  );

  @override
  AppColors copyWith({
    Color? brandPrimary,
    Color? brandHover,
    Color? brandPressed,
    Color? brandSubtle,
    Color? brand25,
    Color? bgPrimary,
    Color? bgSecondary,
    Color? bgTertiary,
    Color? bgInverse,
    Color? borderDefault,
    Color? borderSubtle,
    Color? borderStrong,
    Color? surface0,
    Color? surface1,
    Color? surface2,
    Color? surface3,
    Color? surface4,
    Color? fgPrimary,
    Color? fgSecondary,
    Color? fgTertiary,
    Color? fgDisabled,
    Color? fgInverse,
    Color? successBg,
    Color? successFg,
    Color? successBorder,
    Color? errorBg,
    Color? errorFg,
    Color? errorBorder,
    Color? warningBg,
    Color? warningFg,
    Color? warningBorder,
    List<Color>? balanceGradient,
    List<Color>? splashGradient,
  }) {
    return AppColors(
      brandPrimary: brandPrimary ?? this.brandPrimary,
      brandHover: brandHover ?? this.brandHover,
      brandPressed: brandPressed ?? this.brandPressed,
      brandSubtle: brandSubtle ?? this.brandSubtle,
      brand25: brand25 ?? this.brand25,
      bgPrimary: bgPrimary ?? this.bgPrimary,
      bgSecondary: bgSecondary ?? this.bgSecondary,
      bgTertiary: bgTertiary ?? this.bgTertiary,
      bgInverse: bgInverse ?? this.bgInverse,
      borderDefault: borderDefault ?? this.borderDefault,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderStrong: borderStrong ?? this.borderStrong,
      surface0: surface0 ?? this.surface0,
      surface1: surface1 ?? this.surface1,
      surface2: surface2 ?? this.surface2,
      surface3: surface3 ?? this.surface3,
      surface4: surface4 ?? this.surface4,
      fgPrimary: fgPrimary ?? this.fgPrimary,
      fgSecondary: fgSecondary ?? this.fgSecondary,
      fgTertiary: fgTertiary ?? this.fgTertiary,
      fgDisabled: fgDisabled ?? this.fgDisabled,
      fgInverse: fgInverse ?? this.fgInverse,
      successBg: successBg ?? this.successBg,
      successFg: successFg ?? this.successFg,
      successBorder: successBorder ?? this.successBorder,
      errorBg: errorBg ?? this.errorBg,
      errorFg: errorFg ?? this.errorFg,
      errorBorder: errorBorder ?? this.errorBorder,
      warningBg: warningBg ?? this.warningBg,
      warningFg: warningFg ?? this.warningFg,
      warningBorder: warningBorder ?? this.warningBorder,
      balanceGradient: balanceGradient ?? this.balanceGradient,
      splashGradient: splashGradient ?? this.splashGradient,
    );
  }

  @override
  AppColors lerp(covariant ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    List<Color> gradient(List<Color> a, List<Color> b) {
      final length = a.length < b.length ? a.length : b.length;
      return List.generate(length, (i) => Color.lerp(a[i], b[i], t)!);
    }

    return AppColors(
      brandPrimary: c(brandPrimary, other.brandPrimary),
      brandHover: c(brandHover, other.brandHover),
      brandPressed: c(brandPressed, other.brandPressed),
      brandSubtle: c(brandSubtle, other.brandSubtle),
      brand25: c(brand25, other.brand25),
      bgPrimary: c(bgPrimary, other.bgPrimary),
      bgSecondary: c(bgSecondary, other.bgSecondary),
      bgTertiary: c(bgTertiary, other.bgTertiary),
      bgInverse: c(bgInverse, other.bgInverse),
      borderDefault: c(borderDefault, other.borderDefault),
      borderSubtle: c(borderSubtle, other.borderSubtle),
      borderStrong: c(borderStrong, other.borderStrong),
      surface0: c(surface0, other.surface0),
      surface1: c(surface1, other.surface1),
      surface2: c(surface2, other.surface2),
      surface3: c(surface3, other.surface3),
      surface4: c(surface4, other.surface4),
      fgPrimary: c(fgPrimary, other.fgPrimary),
      fgSecondary: c(fgSecondary, other.fgSecondary),
      fgTertiary: c(fgTertiary, other.fgTertiary),
      fgDisabled: c(fgDisabled, other.fgDisabled),
      fgInverse: c(fgInverse, other.fgInverse),
      successBg: c(successBg, other.successBg),
      successFg: c(successFg, other.successFg),
      successBorder: c(successBorder, other.successBorder),
      errorBg: c(errorBg, other.errorBg),
      errorFg: c(errorFg, other.errorFg),
      errorBorder: c(errorBorder, other.errorBorder),
      warningBg: c(warningBg, other.warningBg),
      warningFg: c(warningFg, other.warningFg),
      warningBorder: c(warningBorder, other.warningBorder),
      balanceGradient: gradient(balanceGradient, other.balanceGradient),
      splashGradient: gradient(splashGradient, other.splashGradient),
    );
  }
}

/// Convenience accessor so widgets can just write `context.colors.brandPrimary`.
extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>() ?? AppColors.light;
}
