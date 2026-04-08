import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFFe8eaf0);
  static const Color surface = Color(0xFFe8eaf0);
  static const Color primary = Color(0xFF6366f1);
  static const Color primaryContainer = Color(0xFF818cf8);
  static const Color tertiary = Color(0xFF7c3aed);
  static const Color tertiaryContainer = Color(0xFFa78bfa);
  static const Color onSurface = Color(0xFF2e3040);
  static const Color onSurfaceVariant = Color(0xFF585a68);
  static const Color outline = Color(0xFF8a8c9a);
  static const Color outlineVariant = Color(0xFFd0d2dc);
  static const Color surfaceContainer = Color(0xFFe2e4ea);
  static const Color surfaceContainerHigh = Color(0xFFdcdee4);
  static const Color surfaceDim = Color(0xFFd4d6dc);
  static const Color error = Color(0xFFdc2626);
  static const Color secondary = Color(0xFF6c6e7e);
}

class AppTheme {
  static BoxDecoration neomorphicRaised({double radius = 16}) => BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            offset: const Offset(6, 6),
            blurRadius: 12,
          ),
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.8),
            offset: const Offset(-6, -6),
            blurRadius: 12,
          ),
        ],
      );

  static BoxDecoration neomorphicInset({double radius = 12}) => BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            offset: const Offset(3, 3),
            blurRadius: 8,
          ),
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.7),
            offset: const Offset(-3, -3),
            blurRadius: 8,
          ),
        ],
      );

  static ThemeData get theme {
    final base = GoogleFonts.plusJakartaSansTextTheme(
      ThemeData.light().textTheme,
    );
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.primary,
        onPrimary: Colors.white,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: Colors.white,
        secondary: AppColors.secondary,
        onSecondary: Colors.white,
        secondaryContainer: Color(0xFFd8dae6),
        onSecondaryContainer: AppColors.onSurface,
        tertiary: AppColors.tertiary,
        onTertiary: Colors.white,
        tertiaryContainer: AppColors.tertiaryContainer,
        onTertiaryContainer: Colors.white,
        error: AppColors.error,
        onError: Colors.white,
        errorContainer: Color(0xFFfee2e2),
        onErrorContainer: Color(0xFF991b1b),
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        outline: AppColors.outline,
      ),
      textTheme: base,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          color: AppColors.onSurface,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: AppColors.onSurface),
      ),
    );
  }
}
