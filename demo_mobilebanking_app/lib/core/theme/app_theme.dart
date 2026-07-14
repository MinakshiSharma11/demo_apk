import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_dimensions.dart';
import 'app_text_styles.dart';

/// Builds the two [ThemeData] objects the app switches between.
///
/// Both themes are generated from the same [AppColors] tokens, so adding a
/// third theme (e.g. an AMOLED "true black" mode) later just means adding a
/// new [AppColors] palette and a matching `ThemeData` getter here.
class AppTheme {
  AppTheme._();

  static ThemeData get light => _build(AppColors.light, Brightness.light);
  static ThemeData get dark => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors colors, Brightness brightness) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.bgPrimary,
      primaryColor: colors.brandPrimary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: colors.brandPrimary,
        brightness: brightness,
        primary: colors.brandPrimary,
        error: colors.errorFg,
        surface: colors.surface0,
      ),
      extensions: [colors],
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surface0,
        foregroundColor: colors.fgPrimary,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: AppTextStyles.h3.copyWith(color: colors.fgPrimary),
        iconTheme: IconThemeData(color: colors.fgPrimary),
      ),
      dividerTheme: DividerThemeData(color: colors.borderSubtle, thickness: 1, space: 1),
      textTheme: TextTheme(
        headlineLarge: AppTextStyles.h1.copyWith(color: colors.fgPrimary),
        headlineMedium: AppTextStyles.h2.copyWith(color: colors.fgPrimary),
        titleMedium: AppTextStyles.h3.copyWith(color: colors.fgPrimary),
        bodyLarge: AppTextStyles.body.copyWith(color: colors.fgPrimary),
        bodyMedium: AppTextStyles.body.copyWith(color: colors.fgSecondary),
        bodySmall: AppTextStyles.caption.copyWith(color: colors.fgTertiary),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface1,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          borderSide: BorderSide(color: colors.borderDefault, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          borderSide: BorderSide(color: colors.borderDefault, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          borderSide: BorderSide(color: colors.brandPrimary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          borderSide: BorderSide(color: colors.errorFg, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          borderSide: BorderSide(color: colors.errorFg, width: 1.5),
        ),
        hintStyle: TextStyle(color: colors.fgTertiary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.brandPrimary,
          foregroundColor: colors.fgInverse,
          disabledBackgroundColor: colors.surface2,
          disabledForegroundColor: colors.fgDisabled,
          minimumSize: const Size.fromHeight(AppDimensions.inputHeight),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.sm)),
          textStyle: AppTextStyles.button,
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(AppDimensions.inputHeight),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.sm)),
          textStyle: AppTextStyles.button,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.brandPrimary,
          textStyle: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colors.surface0,
        selectedItemColor: colors.brandPrimary,
        unselectedItemColor: colors.fgTertiary,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
        elevation: 0,
      ),
      drawerTheme: DrawerThemeData(backgroundColor: colors.surface0),
      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.resolveWith(
          (states) => states.contains(MaterialState.selected) ? colors.brandPrimary : colors.surface2,
        ),
        trackColor: MaterialStateProperty.resolveWith(
          (states) => states.contains(MaterialState.selected) ? colors.brandSubtle : colors.borderDefault,
        ),
      ),
    );
  }
}
