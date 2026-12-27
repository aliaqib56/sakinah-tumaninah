import 'package:flutter/material.dart';

class AppTheme {
  // Tahajjud Deep Emerald Sanctuary (Dark)
  static const Color darkBgDeep = Color(0xFF041311);
  static const Color darkBgMid = Color(0xFF07201C);
  static const Color darkSurface = Color(0xFF0B2924);
  static const Color darkSurfaceStrong = Color(0xFF0E342E);
  static const Color gold = Color(0xFFDFBC74);
  static const Color goldDeep = Color(0xFFB89146);
  static const Color teal = Color(0xFF2EA48C);
  static const Color darkText = Color(0xFFF3EFE4);
  static const Color darkTextSoft = Color(0xFFB8C7C1);
  static const Color darkTextMuted = Color(0xFF7F9A91);

  // Fajr Mist (Light)
  static const Color lightBg = Color(0xFFF5EFE3);
  static const Color lightSurface = Color(0xFFFFFCF6);
  static const Color lightGold = Color(0xFF9A7026);
  static const Color lightTeal = Color(0xFF1E7463);
  static const Color lightText = Color(0xFF16302A);
  static const Color lightTextSoft = Color(0xFF3C5951);
  static const Color lightTextMuted = Color(0xFF668078);

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBgDeep,
      colorScheme: const ColorScheme.dark(
        primary: gold,
        onPrimary: Color(0xFF061B17),
        secondary: teal,
        onSecondary: darkText,
        surface: darkSurface,
        onSurface: darkText,
      ),
      cardTheme: CardThemeData(
        color: darkSurface.withValues(alpha: 0.86),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: gold.withValues(alpha: 0.18)),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        foregroundColor: darkText,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: darkBgDeep.withValues(alpha: 0.94),
        indicatorColor: gold.withValues(alpha: 0.16),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 11,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? gold : darkTextMuted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? gold : darkTextMuted, size: 22);
        }),
      ),
    );
  }

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: lightBg,
      colorScheme: const ColorScheme.light(
        primary: lightTeal,
        onPrimary: lightSurface,
        secondary: lightGold,
        onSecondary: lightSurface,
        surface: lightSurface,
        onSurface: lightText,
      ),
      cardTheme: CardThemeData(
        color: lightSurface.withValues(alpha: 0.92),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: lightTeal.withValues(alpha: 0.18)),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        foregroundColor: lightText,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: lightSurface.withValues(alpha: 0.96),
        indicatorColor: lightTeal.withValues(alpha: 0.12),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 11,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? lightTeal : lightTextMuted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? lightTeal : lightTextMuted,
            size: 22,
          );
        }),
      ),
    );
  }

  static Color accent(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? gold : lightGold;

  static Color softText(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkTextSoft
          : lightTextSoft;

  static Color mutedText(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkTextMuted
          : lightTextMuted;
}
