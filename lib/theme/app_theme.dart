import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_provider_straterkit2/configs/res/color.dart';

class AppTheme {
  AppTheme._();

  static const _font = 'poppins';

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static OutlineInputBorder _border(BorderSide side) =>
      OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: side);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final scheme = (isDark ? const ColorScheme.dark() : const ColorScheme.light()).copyWith(
      primary: AppColors.primary,
      onPrimary: AppColors.whiteColor,
      secondary: AppColors.secondary,
      onSecondary: AppColors.whiteColor,
      error: AppColors.error,
    );

    final background = isDark ? Colors.grey.shade900 : AppColors.whiteColor;
    final fieldFill = isDark ? Colors.grey.shade800 : Colors.grey.shade100;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: _font,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      textTheme: _textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: isDark ? AppColors.whiteColor : AppColors.blackColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: overlayStyle(isDark),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: background,
        selectedItemColor: AppColors.primary,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: fieldFill,
        hintStyle: TextStyle(color: isDark ? Colors.grey.shade600 : Colors.grey.shade400),
        errorStyle: const TextStyle(color: AppColors.error),
        prefixStyle: TextStyle(color: isDark ? Colors.grey.shade100 : Colors.grey.shade900),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: _border(BorderSide.none),
        enabledBorder: _border(BorderSide.none),
        focusedBorder: _border(const BorderSide(color: AppColors.primary, width: 1.5)),
        errorBorder: _border(const BorderSide(color: AppColors.error)),
        focusedErrorBorder: _border(const BorderSide(color: AppColors.error, width: 1.5)),
      ),
      // সব ElevatedButton / RoundButton এর চেহারা এখানে
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.whiteColor,
          disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.6),
          disabledForegroundColor: AppColors.whiteColor,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: background,
        headerBackgroundColor: AppColors.primary,
        headerForegroundColor: AppColors.whiteColor,
        surfaceTintColor: Colors.transparent,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
              (s) => s.contains(WidgetState.selected) ? AppColors.primary : AppColors.greyColor,
        ),
      ),
      cardTheme: CardThemeData(
        color: isDark ? Colors.grey.shade800 : Colors.grey.shade100,
        elevation: 2,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  static SystemUiOverlayStyle overlayStyle(bool isDark) {
    final b = isDark ? Brightness.dark : Brightness.light;
    final c = AppColors.navBarFor(b); // test: dark=red, light=green
    return SystemUiOverlayStyle(
      statusBarColor: c,
      statusBarIconBrightness: Brightness.light, // Android icon (সাদা)
      statusBarBrightness: Brightness.dark, // iOS
      systemNavigationBarColor: c,
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarContrastEnforced: false,
    );
  }

  static const TextTheme _textTheme = TextTheme(
    displayLarge: TextStyle(fontSize: 36, fontWeight: FontWeight.w600),
    displayMedium: TextStyle(fontSize: 32, fontWeight: FontWeight.w600),
    displaySmall: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
    headlineMedium: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
    headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
    titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
    titleMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
    titleSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
    bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
    bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
    bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
    labelLarge: TextStyle(fontSize: 10, fontWeight: FontWeight.w400),
  );
}
