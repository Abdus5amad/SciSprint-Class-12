import 'package:material_ui/material_ui.dart';

class BioColors {
  static const Color primary = Color(0xFF16A36A);
  static const Color primaryDark = Color(0xFF0E7A4E);
  static const Color primaryLight = Color(0xFFDFF5EA);
  static const Color accentTeal = Color(0xFF0D9488);
  static const Color accentAmber = Color(0xFFD97706);
  static const Color accentCoral = Color(0xFFDC2626);
  static const Color accentBlue = Color(0xFF2563EB);
  static const Color accentPurple = Color(0xFF7C3AED);

  // Light theme
  static const Color bgLight = Color(0xFFF8FAF7);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF1F2937);
  static const Color textSecondaryLight = Color(0xFF4B5563);
  static const Color borderLight = Color(0xFFE2E8E4);

  // Dark theme
  static const Color bgDark = Color(0xFF0E1512);
  static const Color surfaceDark = Color(0xFF16201C);
  static const Color surfaceElevatedDark = Color(0xFF1E2B26);
  static const Color textPrimaryDark = Color(0xFFF1F5F3);
  static const Color textSecondaryDark = Color(0xFF9FB2A9);
  static const Color borderDark = Color(0xFF2A3B34);
}

class AppTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: BioColors.primary,
      brightness: Brightness.light,
      primary: BioColors.primary,
      onPrimary: Colors.white,
      secondary: BioColors.accentTeal,
      surface: BioColors.surfaceLight,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: BioColors.bgLight,
      cardTheme: CardThemeData(
        color: BioColors.surfaceLight,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: BioColors.borderLight),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: BioColors.bgLight,
        foregroundColor: BioColors.textPrimaryLight,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: BioColors.textPrimaryLight,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: BioColors.surfaceLight,
        indicatorColor: BioColors.primaryLight,
        surfaceTintColor: Colors.transparent,
        elevation: 3,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: BioColors.primaryDark,
            );
          }
          return const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: BioColors.textSecondaryLight,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: BioColors.primaryDark, size: 24);
          }
          return const IconThemeData(color: BioColors.textSecondaryLight, size: 22);
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: BioColors.primaryLight,
        labelStyle: const TextStyle(
          color: BioColors.primaryDark,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        side: BorderSide.none,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: BioColors.textPrimaryLight,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
        titleLarge: TextStyle(
          color: BioColors.textPrimaryLight,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        titleMedium: TextStyle(
          color: BioColors.textPrimaryLight,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(
          color: BioColors.textPrimaryLight,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          color: BioColors.textSecondaryLight,
          height: 1.45,
        ),
      ),
    );
  }

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: BioColors.primary,
      brightness: Brightness.dark,
      primary: BioColors.primary,
      onPrimary: Colors.white,
      secondary: BioColors.accentTeal,
      surface: BioColors.surfaceDark,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: BioColors.bgDark,
      cardTheme: CardThemeData(
        color: BioColors.surfaceDark,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: BioColors.borderDark),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: BioColors.bgDark,
        foregroundColor: BioColors.textPrimaryDark,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: BioColors.textPrimaryDark,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: BioColors.surfaceDark,
        indicatorColor: BioColors.primary.withValues(alpha: 0.24),
        surfaceTintColor: Colors.transparent,
        elevation: 3,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xFF5EE3AE),
            );
          }
          return const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: BioColors.textSecondaryDark,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: Color(0xFF5EE3AE), size: 24);
          }
          return const IconThemeData(color: BioColors.textSecondaryDark, size: 22);
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: BioColors.primary.withValues(alpha: 0.2),
        labelStyle: const TextStyle(
          color: Color(0xFF6EE7B7),
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        side: BorderSide.none,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: BioColors.textPrimaryDark,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
        titleLarge: TextStyle(
          color: BioColors.textPrimaryDark,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        titleMedium: TextStyle(
          color: BioColors.textPrimaryDark,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(
          color: BioColors.textPrimaryDark,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          color: BioColors.textSecondaryDark,
          height: 1.45,
        ),
      ),
    );
  }
}
