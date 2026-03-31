import 'package:flutter/material.dart';

class AppTheme {
  static const _ink = Color(0xFF1F2A44);
  static const _bookingBlue = Color(0xFF0A4ABF);
  static const _bookingBlueDeep = Color(0xFF003B95);
  static const _sky = Color(0xFFE8F0FF);
  static const _mist = Color(0xFFF5F7FB);
  static const _coral = Color(0xFFC23D4B);
  static const _gold = Color(0xFFF3B740);

  static ThemeData light() {
    final colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: _bookingBlueDeep,
      onPrimary: Colors.white,
      secondary: _bookingBlue,
      onSecondary: Colors.white,
      error: _coral,
      onError: Colors.white,
      surface: Colors.white,
      onSurface: _ink,
      surfaceContainerHighest: const Color(0xFFF0F4FA),
      onSurfaceVariant: const Color(0xFF637188),
      outline: const Color(0xFFD5DFEB),
      outlineVariant: const Color(0xFFE7EDF5),
      shadow: const Color(0x180F2341),
      scrim: const Color(0x6B0F2341),
      inverseSurface: _ink,
      onInverseSurface: Colors.white,
      inversePrimary: _sky,
      primaryContainer: _sky,
      onPrimaryContainer: _ink,
      secondaryContainer: const Color(0xFFDDE8FF),
      onSecondaryContainer: _bookingBlueDeep,
      tertiary: _gold,
      onTertiary: _ink,
      tertiaryContainer: const Color(0xFFFFF1CB),
      onTertiaryContainer: _ink,
    );

    final baseTextTheme = Typography.material2021().black.apply(
      bodyColor: _ink,
      displayColor: _ink,
      fontFamily: 'Manrope',
    );
    final displayFont = Typography.material2021().black.apply(
      bodyColor: _ink,
      displayColor: _ink,
      fontFamily: 'Outfit',
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: _mist,
      textTheme: baseTextTheme.copyWith(
        displayLarge: displayFont.displayLarge?.copyWith(
          color: _ink,
          fontWeight: FontWeight.w800,
          letterSpacing: -1.8,
        ),
        displayMedium: displayFont.displayMedium?.copyWith(
          color: _ink,
          fontWeight: FontWeight.w800,
          letterSpacing: -1.3,
        ),
        displaySmall: displayFont.displaySmall?.copyWith(
          color: _ink,
          fontWeight: FontWeight.w800,
          letterSpacing: -1,
        ),
        headlineLarge: displayFont.headlineLarge?.copyWith(
          color: _ink,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.9,
        ),
        headlineMedium: displayFont.headlineMedium?.copyWith(
          color: _ink,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.7,
        ),
        headlineSmall: displayFont.headlineSmall?.copyWith(
          color: _ink,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
        titleLarge: baseTextTheme.titleLarge?.copyWith(
          color: _ink,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.3,
        ),
        titleMedium: baseTextTheme.titleMedium?.copyWith(
          color: _ink,
          fontSize: 16,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        titleSmall: baseTextTheme.titleSmall?.copyWith(
          color: _ink,
          fontSize: 13.5,
          fontWeight: FontWeight.w700,
        ),
        labelLarge: baseTextTheme.labelLarge?.copyWith(
          color: const Color(0xFF3D4B63),
          fontWeight: FontWeight.w700,
          fontSize: 13,
          letterSpacing: 0.1,
        ),
        bodyLarge: baseTextTheme.bodyLarge?.copyWith(
          color: const Color(0xFF415067),
          fontSize: 15.2,
          height: 1.5,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          color: const Color(0xFF66758B),
          fontSize: 13.4,
          height: 1.5,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: _ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 56,
        backgroundColor: Colors.transparent,
        indicatorColor: _sky,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: _bookingBlueDeep, size: 20);
          }

          return const IconThemeData(color: Color(0xFF7B899E), size: 18);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);

          return TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w700,
            fontSize: 10.2,
            color: isSelected ? _bookingBlueDeep : const Color(0xFF74849A),
          );
        }),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        backgroundColor: Colors.white,
        selectedColor: colorScheme.primaryContainer,
        labelStyle: const TextStyle(
          fontFamily: 'Manrope',
          color: _ink,
          fontWeight: FontWeight.w700,
        ),
        side: BorderSide(color: colorScheme.outlineVariant),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: _bookingBlueDeep,
          foregroundColor: Colors.white,
          shadowColor: _bookingBlueDeep.withValues(alpha: 0.18),
          elevation: 0,
          minimumSize: const Size(0, 58),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w800,
            fontSize: 14.5,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: _bookingBlueDeep,
          side: BorderSide(color: colorScheme.outline),
          minimumSize: const Size(0, 56),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        hintStyle: baseTextTheme.bodyMedium?.copyWith(
          color: const Color(0xFF90A0B7),
        ),
        labelStyle: baseTextTheme.labelLarge?.copyWith(
          color: const Color(0xFF607088),
        ),
        prefixIconColor: const Color(0xFF73829A),
        suffixIconColor: const Color(0xFF73829A),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: _bookingBlueDeep, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: _coral),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: _coral, width: 1.5),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),
      dividerColor: colorScheme.outlineVariant,
    );
  }
}
