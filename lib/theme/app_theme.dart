import 'package:material_ui/material_ui.dart';

class BioColors {
  // Brand
  static const Color primary = Color(0xFF16A36A); // Emerald green
  static const Color primaryDark = Color(0xFF0E7A4E);
  static const Color primaryLight = Color(0xFFDFF5EA);
  static const Color secondary = Color(0xFF0F766E); // Deep teal
  static const Color secondaryLight = Color(0xFFCCFBF1);

  // Subject accents (coordinated & distinct)
  static const Color biology = Color(0xFF16A36A); // Emerald
  static const Color biologySoft = Color(0xFFDFF5EA);
  static const Color chemistry = Color(0xFF6D28D9); // Royal Violet
  static const Color chemistrySoft = Color(0xFFEDE9FE);
  static const Color physics = Color(0xFF2563EB); // Cobalt Blue
  static const Color physicsSoft = Color(0xFFDBEAFE);

  // Semantic
  static const Color success = Color(0xFF16A36A);
  static const Color warning = Color(0xFFD97706);
  static const Color error = Color(0xFFDC2626);
  static const Color reviewPurple = Color(0xFF7C3AED);

  // Backwards-compatible aliases
  static const Color accentTeal = secondary;
  static const Color accentAmber = warning;
  static const Color accentCoral = error;
  static const Color accentBlue = physics;
  static const Color accentPurple = chemistry;

  // Light surfaces
  static const Color bgLight = Color(0xFFF6F8F7);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceSubtleLight = Color(0xFFEEF3F0);
  static const Color textPrimaryLight = Color(0xFF111827);
  static const Color textSecondaryLight = Color(0xFF4B5563);
  static const Color textMutedLight = Color(0xFF6B7280);
  static const Color borderLight = Color(0xFFE0E7E3);

  // Dark surfaces (layered, never pure flat black)
  static const Color bgDark = Color(0xFF0D1411);
  static const Color surfaceDark = Color(0xFF141E1A);
  static const Color surfaceElevatedDark = Color(0xFF1B2823);
  static const Color textPrimaryDark = Color(0xFFF2F7F4);
  static const Color textSecondaryDark = Color(0xFFA7BDB3);
  static const Color textMutedDark = Color(0xFF7C948A);
  static const Color borderDark = Color(0xFF263831);
}

class AppTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: BioColors.primary,
      brightness: Brightness.light,
      primary: BioColors.primary,
      onPrimary: Colors.white,
      secondary: BioColors.secondary,
      onSecondary: Colors.white,
      surface: BioColors.surfaceLight,
      error: BioColors.error,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: BioColors.bgLight,
      dividerColor: BioColors.borderLight,
      cardTheme: CardThemeData(
        color: BioColors.surfaceLight,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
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
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: BioColors.surfaceLight,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: BioColors.surfaceLight,
        hintStyle: const TextStyle(color: BioColors.textMutedLight),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: BioColors.borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: BioColors.borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: BioColors.primary, width: 1.5),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: BioColors.surfaceLight,
        indicatorColor: BioColors.primaryLight,
        surfaceTintColor: Colors.transparent,
        elevation: 4,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: BioColors.primaryDark,
            );
          }
          return const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
            color: BioColors.textSecondaryLight,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: BioColors.primaryDark, size: 24);
          }
          return const IconThemeData(
              color: BioColors.textSecondaryLight, size: 22);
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
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: BioColors.textPrimaryLight,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.6,
          height: 1.18,
        ),
        titleLarge: TextStyle(
          color: BioColors.textPrimaryLight,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.35,
        ),
        titleMedium: TextStyle(
          color: BioColors.textPrimaryLight,
          fontWeight: FontWeight.w700,
        ),
        bodyLarge: TextStyle(
          color: BioColors.textPrimaryLight,
          height: 1.52,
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
      secondary: const Color(0xFF2DD4BF),
      onSecondary: BioColors.bgDark,
      surface: BioColors.surfaceDark,
      error: const Color(0xFFF87171),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: BioColors.bgDark,
      dividerColor: BioColors.borderDark,
      cardTheme: CardThemeData(
        color: BioColors.surfaceDark,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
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
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: BioColors.surfaceElevatedDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: BioColors.surfaceElevatedDark,
        hintStyle: const TextStyle(color: BioColors.textMutedDark),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: BioColors.borderDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: BioColors.borderDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: BioColors.primary, width: 1.5),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: BioColors.surfaceDark,
        indicatorColor: BioColors.primary.withValues(alpha: 0.24),
        surfaceTintColor: Colors.transparent,
        elevation: 4,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: Color(0xFF5EE3AE),
            );
          }
          return const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
            color: BioColors.textSecondaryDark,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: Color(0xFF5EE3AE), size: 24);
          }
          return const IconThemeData(
              color: BioColors.textSecondaryDark, size: 22);
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: BioColors.primary.withValues(alpha: 0.20),
        labelStyle: const TextStyle(
          color: Color(0xFF6EE7B7),
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        side: BorderSide.none,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: BioColors.textPrimaryDark,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.6,
          height: 1.18,
        ),
        titleLarge: TextStyle(
          color: BioColors.textPrimaryDark,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.35,
        ),
        titleMedium: TextStyle(
          color: BioColors.textPrimaryDark,
          fontWeight: FontWeight.w700,
        ),
        bodyLarge: TextStyle(
          color: BioColors.textPrimaryDark,
          height: 1.52,
        ),
        bodyMedium: TextStyle(
          color: BioColors.textSecondaryDark,
          height: 1.45,
        ),
      ),
    );
  }
}
