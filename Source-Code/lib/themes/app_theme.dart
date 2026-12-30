import 'package:flutter/material.dart';

/// Material 3 theme configuration for Reuniteva.
/// Palette: Navy Blue (primary), crisp White (surfaces), Soft Orange (accent).
class AppTheme {
  AppTheme._();

  // Brand palette
  static const Color navy = Color(0xFF0F2942);
  static const Color navyLight = Color(0xFF1E3F5E);
  static const Color navyDark = Color(0xFF091B2C);

  static const Color softOrange = Color(0xFFF4A261);
  static const Color softOrangeDeep = Color(0xFFE07A38);
  static const Color softOrangeTint = Color(0xFFFFF1E4);

  static const Color white = Color(0xFFFFFFFF);
  static const Color canvasLight = Color(0xFFF5F7FA);
  static const Color borderLight = Color(0xFFE3E8EF);
  static const Color textMutedLight = Color(0xFF5A6B7C);

  static const Color canvasDark = Color(0xFF0A141F);
  static const Color surfaceDark = Color(0xFF132233);
  static const Color borderDark = Color(0xFF23374D);

  static ThemeData get lightTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: navy,
      onPrimary: white,
      primaryContainer: Color(0xFFE6EEF6),
      onPrimaryContainer: navy,
      secondary: softOrange,
      onSecondary: navyDark,
      secondaryContainer: softOrangeTint,
      onSecondaryContainer: Color(0xFF7A3B12),
      tertiary: navyLight,
      onTertiary: white,
      error: Color(0xFFD64545),
      onError: white,
      surface: white,
      onSurface: navy,
      onSurfaceVariant: textMutedLight,
      outline: borderLight,
      outlineVariant: Color(0xFFEEF2F6),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: canvasLight,
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
          color: navy,
        ),
        headlineSmall: TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: navy,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: navy,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: navy,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          height: 1.45,
          color: textMutedLight,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          color: textMutedLight,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: white,
        foregroundColor: navy,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: borderLight, width: 1),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: white,
        selectedColor: navy,
        secondarySelectedColor: navy,
        labelStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: navy,
        ),
        secondaryLabelStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: white,
        ),
        side: const BorderSide(color: borderLight),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: softOrange,
          foregroundColor: navyDark,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: navy,
          foregroundColor: white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: white,
        hintStyle: const TextStyle(color: textMutedLight, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: navy, width: 1.6),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: softOrange,
        foregroundColor: navyDark,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: white,
        indicatorColor: softOrangeTint,
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? navy : textMutedLight,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? navy : textMutedLight,
          );
        }),
      ),
      navigationRailTheme: const NavigationRailThemeData(
        backgroundColor: white,
        indicatorColor: softOrangeTint,
        selectedIconTheme: IconThemeData(color: navy),
        unselectedIconTheme: IconThemeData(color: textMutedLight),
        selectedLabelTextStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: navy,
        ),
        unselectedLabelTextStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: textMutedLight,
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: softOrange,
      onPrimary: navyDark,
      primaryContainer: Color(0xFF1F3852),
      onPrimaryContainer: white,
      secondary: softOrange,
      onSecondary: navyDark,
      secondaryContainer: Color(0xFF3E2B1E),
      onSecondaryContainer: Color(0xFFFFD8B8),
      tertiary: Color(0xFF7FA6CC),
      onTertiary: navyDark,
      error: Color(0xFFFF6B6B),
      onError: navyDark,
      surface: surfaceDark,
      onSurface: white,
      onSurfaceVariant: Color(0xFFAAB8C7),
      outline: borderDark,
      outlineVariant: Color(0xFF1A2D42),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: canvasDark,
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: surfaceDark,
        foregroundColor: white,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: surfaceDark,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: borderDark, width: 1),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: softOrange,
        foregroundColor: navyDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }
}
