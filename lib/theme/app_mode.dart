import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // =====================
  // Light Color Scheme
  // =====================
  static const ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF2196F3),
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFE3F2FD),
    onPrimaryContainer: Color(0xFF0D47A1),
    secondary: Color(0xFF4CAF50),
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFE8F5E9),
    onSecondaryContainer: Color(0xFF1B5E20),
    tertiary: Color(0xFF4CAF50),
    onTertiary: Colors.white,
    tertiaryContainer: Color(0xFFE8F5E9),
    onTertiaryContainer: Color(0xFF1B5E20),
    error: Color(0xFFB3261E),
    onError: Colors.white,
    errorContainer: Color(0xFFF9DEDC),
    onErrorContainer: Color(0xFF410E0B),
    surface: Color(0xFFF0F0F0),
    onSurface: Color(0xFF333333),
    onSurfaceVariant: Color(0xFF666666),
    outline: Color(0xFFBDBDBD),
    outlineVariant: Color(0xFFE0E0E0),
    inverseSurface: Color(0xFF303030),
    onInverseSurface: Color(0xFFE0E0E0),
    inversePrimary: Color(0xFF64B5F6),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    surfaceTint: Color(0xFF2196F3),
  );

  // =====================
  // Dark Color Scheme
  // =====================
  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF2196F3), // نفس اللون النهاري ليظل حيويًا
    onPrimary: Colors.white,
    primaryContainer: Color(0xFF0B3D91),
    onPrimaryContainer: Color(0xFFD7EFFE),
    secondary: Color(0xFF4CAF50), // نفس اللون النهاري ليظل حيويًا
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFF2E7D32),
    onSecondaryContainer: Color(0xFFC8E6C9),
    tertiary: Color(0xFF81C784),
    onTertiary: Colors.white,
    tertiaryContainer: Color(0xFF2E7D32),
    onTertiaryContainer: Color(0xFFC8E6C9),
    error: Color(0xFFF2B8B5),
    onError: Color(0xFF601410),
    errorContainer: Color(0xFF8C1D18),
    onErrorContainer: Color(0xFFF9DEDC),
    surface: Color(0xFF1E1E1E), // لون رمادي داكن بدلاً من الأسود النقي
    onSurface: Color(0xFFF5F5F5), // لون أبيض فاتح جدًا لتحسين التباين
    onSurfaceVariant: Color(0xFF9E9E9E),
    outline: Color(0xFF616161),
    outlineVariant: Color(0xFF3D3D3D),
    inverseSurface: Color(0xFFE0E0E0),
    onInverseSurface: Color(0xFF121212),
    inversePrimary: Color(0xFF2196F3),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    surfaceTint: Color(0xFF64B5F6),
  );

  // =====================
  // Typography (Cairo للعناوين، Tajawal للنصوص)
  // =====================
  static TextTheme _textTheme(ColorScheme scheme) {
    return TextTheme(
      // Cairo للعناوين
      displayLarge: GoogleFonts.cairo(
        color: scheme.onSurface,
        fontSize: 42,
        fontWeight: FontWeight.w700,
      ),
      displayMedium: GoogleFonts.cairo(
        color: scheme.onSurface,
        fontSize: 36,
        fontWeight: FontWeight.w700,
      ),
      displaySmall: GoogleFonts.cairo(
        color: scheme.onSurface,
        fontSize: 30,
        fontWeight: FontWeight.w700,
      ),

      headlineLarge: GoogleFonts.cairo(
        color: scheme.onSurface,
        fontSize: 26,
        fontWeight: FontWeight.w700,
      ),
      headlineMedium: GoogleFonts.cairo(
        color: scheme.onSurface,
        fontSize: 22,
        fontWeight: FontWeight.w700,
      ),
      headlineSmall: GoogleFonts.cairo(
        color: scheme.onSurface,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),

      titleLarge: GoogleFonts.cairo(
        color: scheme.onSurface,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: GoogleFonts.cairo(
        color: scheme.onSurface,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      titleSmall: GoogleFonts.cairo(
        color: scheme.onSurfaceVariant,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),

      // Tajawal للنصوص
      bodyLarge: GoogleFonts.tajawal(
        color: scheme.onSurface,
        fontSize: 15,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: GoogleFonts.tajawal(
        color: scheme.onSurface,
        fontSize: 13,
        fontWeight: FontWeight.w400,
      ),
      bodySmall: GoogleFonts.tajawal(
        color: scheme.onSurfaceVariant,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),

      labelLarge: GoogleFonts.tajawal(
        color: scheme.onSurface,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: GoogleFonts.tajawal(
        color: scheme.onSurfaceVariant,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      labelSmall: GoogleFonts.tajawal(
        color: scheme.onSurfaceVariant,
        fontSize: 11,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  // =====================
  // ThemeData النهائي
  // =====================
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: _lightScheme,
    scaffoldBackgroundColor: _lightScheme.surface,
    textTheme: _textTheme(_lightScheme),
    appBarTheme: AppBarTheme(
      backgroundColor: _lightScheme.surface,
      foregroundColor: _lightScheme.onSurface,
      elevation: 0,
    ),
    cardTheme: const CardThemeData(elevation: 1, margin: EdgeInsets.all(8)),
    dividerColor: _lightScheme.outline,
    iconTheme: IconThemeData(color: _lightScheme.onSurfaceVariant),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: _darkScheme,
    scaffoldBackgroundColor: _darkScheme.surface,
    textTheme: _textTheme(_darkScheme),
    appBarTheme: AppBarTheme(
      backgroundColor: _darkScheme.surface,
      foregroundColor: _darkScheme.onSurface,
      elevation: 0,
    ),
    cardTheme: const CardThemeData(elevation: 1, margin: EdgeInsets.all(8)),
    dividerColor: _darkScheme.outline,
    iconTheme: IconThemeData(color: _darkScheme.onSurfaceVariant),
  );
}
