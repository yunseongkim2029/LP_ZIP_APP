import 'package:flutter/material.dart';

class AppTheme {
  // Metallic blue gradient colors
  static const Color metallicBlueStart = Color(0xFF0A84FF); // Start of metallic blue
  static const Color metallicBlueEnd = Color(0xFF4F8CFF);   // End of metallic blue
  static const Color accentColor = Color(0xFF34C759); // Accent for highlights
  static const Color backgroundLight = Color(0xFFF2F6FA); // Light background
  static const Color backgroundDark = Color(0xFF181C20);  // Dark background
  static const Color surfaceLight = Colors.white;
  static const Color surfaceDark = Color(0xFF23272B);
  static const Color textLight = Color(0xFF1D1D1F);
  static const Color textDark = Color(0xFFF2F2F7);
  static const Color secondaryTextLight = Color(0xFF8A8A8E);
  static const Color secondaryTextDark = Color(0xFFB0B3B8);

  // Legacy static color constants for backward compatibility
  static const Color primaryColor = metallicBlueStart; // Use metallic blue as primary
  static const Color secondaryTextColor = secondaryTextLight; // Use light secondary for default
  static const Color surfaceColor = surfaceLight; // Use light surface
  static const Color textColor = textLight; // Use light text
  static const Color backgroundColor = backgroundLight; // Use light background

  // Dynamic color scheme for light and dark mode
  static ColorScheme colorScheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return ColorScheme(
      brightness: brightness,
      primary: metallicBlueStart,
      onPrimary: Colors.white,
      secondary: accentColor,
      onSecondary: Colors.white,
      error: Colors.redAccent,
      onError: Colors.white,
      background: isDark ? backgroundDark : backgroundLight,
      onBackground: isDark ? textDark : textLight,
      surface: isDark ? surfaceDark : surfaceLight,
      onSurface: isDark ? textDark : textLight,
    );
  }

  // Dynamic text theme
  static TextTheme textTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return TextTheme(
      displayLarge: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: isDark ? textDark : textLight),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: isDark ? textDark : textLight),
      bodyLarge: TextStyle(fontSize: 17, color: isDark ? textDark : textLight),
      bodyMedium: TextStyle(fontSize: 15, color: isDark ? secondaryTextDark : secondaryTextLight),
      labelLarge: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white),
    );
  }

  // Main ThemeData generator for dynamic theming
  static ThemeData theme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scheme = colorScheme(brightness);
    final text = textTheme(brightness);
    return ThemeData(
      brightness: brightness,
      primaryColor: metallicBlueStart,
      scaffoldBackgroundColor: scheme.background,
      fontFamily: 'Pretendard', // Keep the current font
      colorScheme: scheme,
      textTheme: text,
      appBarTheme: AppBarTheme(
        // Glassmorphism effect for AppBar
        backgroundColor: scheme.background.withOpacity(0.7),
        elevation: 0,
        iconTheme: IconThemeData(color: metallicBlueStart),
        titleTextStyle: text.titleLarge?.copyWith(fontSize: 18),
        foregroundColor: isDark ? textDark : textLight,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          // Gradient background for buttons
          backgroundColor: MaterialStateProperty.resolveWith<Color>((states) {
            if (states.contains(MaterialState.pressed)) {
              return metallicBlueEnd;
            }
            return metallicBlueStart;
          }),
          foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
          padding: MaterialStateProperty.all<EdgeInsets>(const EdgeInsets.symmetric(vertical: 16, horizontal: 24)),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          elevation: MaterialStateProperty.all<double>(6),
          shadowColor: MaterialStateProperty.all<Color>(metallicBlueStart.withOpacity(0.3)),
          textStyle: MaterialStateProperty.all<TextStyle>(text.labelLarge!),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? surfaceDark.withOpacity(0.7) : Colors.white.withOpacity(0.7),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        hintStyle: text.bodyMedium,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: isDark ? surfaceDark.withOpacity(0.8) : surfaceLight.withOpacity(0.8),
        selectedItemColor: metallicBlueStart,
        unselectedItemColor: isDark ? secondaryTextDark : secondaryTextLight,
        selectedLabelStyle: text.bodyMedium?.copyWith(fontWeight: FontWeight.bold, fontSize: 12),
        unselectedLabelStyle: text.bodyMedium?.copyWith(fontSize: 12),
        type: BottomNavigationBarType.fixed,
        elevation: 12,
      ),
      cardTheme: CardThemeData(
        // Glassmorphism effect for cards
        elevation: 8,
        color: isDark ? surfaceDark.withOpacity(0.6) : surfaceLight.withOpacity(0.6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: metallicBlueStart.withOpacity(0.08), width: 1.5),
        ),
        margin: EdgeInsets.zero,
        shadowColor: metallicBlueStart.withOpacity(0.12),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: isDark ? surfaceDark.withOpacity(0.85) : surfaceLight.withOpacity(0.85),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: text.titleLarge,
        contentTextStyle: text.bodyLarge,
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: metallicBlueStart,
          textStyle: text.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // Reusable primary button style with gradient and shadow
  static ButtonStyle get primaryButtonStyle {
    return ElevatedButton.styleFrom(
      backgroundColor: metallicBlueStart,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white),
      elevation: 6,
      shadowColor: metallicBlueStart.withOpacity(0.4),
    );
  }
} 