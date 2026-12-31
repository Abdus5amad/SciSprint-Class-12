import 'package:material_ui/material_ui.dart';

class BioColors {
  // Primary reference palette
  static const Color primary = Color(0xFF19C77A); // Emerald green
  static const Color primaryDark = Color(0xFF0E8E56);
  static const Color primaryLight = Color(0xFF123626);
  static const Color secondary = Color(0xFF0D9488);

  // Subject accents (exact spec)
  static const Color biology = Color(0xFF19C77A); // Emerald green
  static const Color chemistry = Color(0xFF06B6D4); // Cyan / blue
  static const Color physics = Color(0xFFA855F7); // Purple

  // Semantic
  static const Color success = Color(0xFF19C77A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color reviewPurple = Color(0xFFA855F7);

  // Compatibility aliases
  static const Color accentTeal = secondary;
  static const Color accentAmber = warning;
  static const Color accentCoral = error;
  static const Color accentBlue = chemistry;
  static const Color accentPurple = physics;

  // Dark theme (default — pure black reference design)
  static const Color bgDark = Color(0xFF000000);
  static const Color surfaceDark = Color(0xFF17191F);
  static const Color surfaceElevatedDark = Color(0xFF20232B);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFF9CA3AF);
  static const Color textMutedDark = Color(0xFF6B7280);
  static const Color borderDark = Color(0xFF2A2E39);

  // Light theme (optional toggle)
  static const Color bgLight = Color(0xFFF5F7F6);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceSubtleLight = Color(0xFFECEFF1);
  static const Color textPrimaryLight = Color(0xFF111827);
  static const Color textSecondaryLight = Color(0xFF4B5563);
  static const Color textMutedLight = Color(0xFF6B7280);
  static const Color borderLight = Color(0xFFE0E5E9);
}

/// Centralized Notebook Paper & Ink Tokens for Handwritten Notes.
/// Matches the clean, high-readability warm-white ruled paper aesthetic
/// without distracting spiral binding or thick side borders.
class NotebookPaperTokens {
  static const Color paperBg = Color(0xFFFFFFFF);
  static const Color paperWarm = Color(0xFFFFFEF9);
  static const Color ruledLine = Color(0xFFD6E4F0);
  static const Color headerCoral = Color(0xFFFCA5A5);
  static const Color inkBlack = Color(0xFF161A1E);
  static const Color inkCharcoal = Color(0xFF1E242B);
  static const Color inkTermUnderline = Color(0xFF0F2942);
  static const Color highlightYellow = Color(0xFFFEF08A);
  static const Color highlightGreen = Color(0xFFBBF7D0);
  static const Color highlightOrange = Color(0xFFFED7AA);
  static const Color highlightPink = Color(0xFFFBCFE8);
  static const Color highlightBlue = Color(0xFFBAE6FD);
  static const Color highlightPurple = Color(0xFFE9D5FF);
  static const Color formulaBoxBg = Color(0xFFEFF6FF);
  static const String handwritingFamily = 'Kalam';
}

class AppTheme {
  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: BioColors.primary,
      brightness: Brightness.dark,
      primary: BioColors.primary,
      onPrimary: Colors.black,
      secondary: BioColors.chemistry,
      onSecondary: Colors.black,
      surface: BioColors.surfaceDark,
      error: BioColors.error,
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
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: BioColors.borderDark, width: 1),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: BioColors.bgDark,
        foregroundColor: BioColors.textPrimaryDark,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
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
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: BioColors.borderDark),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: BioColors.surfaceDark,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: BioColors.surfaceElevatedDark,
        hintStyle: const TextStyle(color: BioColors.textSecondaryDark),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: BioColors.borderDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: BioColors.borderDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: BioColors.primary, width: 1.5),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFF0A0B0E),
        indicatorColor: BioColors.primary.withValues(alpha: 0.20),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 66,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: BioColors.primary,
            );
          }
          return const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: BioColors.textSecondaryDark,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: BioColors.primary, size: 23);
          }
          return const IconThemeData(
              color: BioColors.textSecondaryDark, size: 22);
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: BioColors.surfaceElevatedDark,
        labelStyle: const TextStyle(
          color: BioColors.primary,
          fontWeight: FontWeight.w700,
          fontSize: 11.5,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: BioColors.borderDark),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
          side: const BorderSide(color: BioColors.borderDark),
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
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          color: BioColors.textSecondaryDark,
          height: 1.42,
        ),
      ),
    );
  }

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: BioColors.primary,
      brightness: Brightness.light,
      primary: BioColors.primaryDark,
      onPrimary: Colors.white,
      secondary: BioColors.chemistry,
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
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: BioColors.borderLight),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: BioColors.bgLight,
        foregroundColor: BioColors.textPrimaryLight,
        surfaceTintColor: Colors.transparent,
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
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: BioColors.surfaceLight,
        indicatorColor: BioColors.primary.withValues(alpha: 0.16),
        surfaceTintColor: Colors.transparent,
        elevation: 2,
        height: 66,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: BioColors.primaryDark,
            );
          }
          return const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: BioColors.textSecondaryLight,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: BioColors.primaryDark, size: 23);
          }
          return const IconThemeData(
              color: BioColors.textSecondaryLight, size: 22);
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFFDFF5EA),
        labelStyle: const TextStyle(
          color: BioColors.primaryDark,
          fontWeight: FontWeight.w700,
          fontSize: 11.5,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        side: BorderSide.none,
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
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          color: BioColors.textSecondaryLight,
          height: 1.42,
        ),
      ),
    );
  }
}
