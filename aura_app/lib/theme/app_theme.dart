import 'package:flutter/material.dart';

/// Aura App Color Palette
/// Dark backgrounds with gold/amber accents and purple gradients
class AuraColors {
  AuraColors._();

  // Primary colors
  static const Color gold = Color(0xFFD4A843);
  static const Color goldLight = Color(0xFFE8C96A);
  static const Color goldDark = Color(0xFFB8922E);

  // Background colors
  static const Color backgroundDark = Color(0xFF1A1210);
  static const Color backgroundCard = Color(0xFF2A2018);
  static const Color backgroundCardLight = Color(0xFF3A2E22);
  static const Color backgroundSurface = Color(0xFF231A14);

  // Purple gradient
  static const Color purpleStart = Color(0xFF6B3FA0);
  static const Color purpleEnd = Color(0xFF9B6FCF);
  static const Color purpleLight = Color(0xFFBFA0E0);

  // Text colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB8A89A);
  static const Color textMuted = Color(0xFF8A7A6C);
  static const Color textOnGold = Color(0xFF1A1210);

  // Accent colors
  static const Color red = Color(0xFFE85454);
  static const Color green = Color(0xFF4CAF50);
  static const Color starYellow = Color(0xFFFFB800);

  // Border & Divider
  static const Color border = Color(0xFF3E3228);
  static const Color divider = Color(0xFF2E241C);

  // Gradient definitions
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [backgroundDark, Color(0xFF2A1F3A)],
  );

  static const LinearGradient purpleGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [purpleStart, purpleEnd],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [goldDark, gold, goldLight],
  );

  static const LinearGradient bottomNavGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF2A1F3A), Color(0xFF4A2F6A)],
  );
}

/// App-wide text styles
class AuraTextStyles {
  AuraTextStyles._();

  static const TextStyle heading1 = TextStyle(
    fontFamily: 'Playfair',
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AuraColors.textPrimary,
  );

  static const TextStyle heading2 = TextStyle(
    fontFamily: 'Playfair',
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AuraColors.textPrimary,
  );

  static const TextStyle heading3 = TextStyle(
    fontFamily: 'Inter',
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AuraColors.textPrimary,
  );

  static const TextStyle subtitle = TextStyle(
    fontFamily: 'Inter',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AuraColors.textSecondary,
  );

  static const TextStyle body = TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AuraColors.textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: 'Inter',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AuraColors.textSecondary,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: 'Inter',
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: AuraColors.textMuted,
  );

  static const TextStyle button = TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AuraColors.textOnGold,
  );

  static const TextStyle navLabel = TextStyle(
    fontFamily: 'Inter',
    fontSize: 10,
    fontWeight: FontWeight.w500,
  );
}

/// App-wide theme data
class AuraTheme {
  AuraTheme._();

  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        primaryColor: AuraColors.gold,
        scaffoldBackgroundColor: AuraColors.backgroundDark,
        fontFamily: 'Inter',
        colorScheme: const ColorScheme.dark(
          primary: AuraColors.gold,
          secondary: AuraColors.purpleStart,
          surface: AuraColors.backgroundCard,
          error: AuraColors.red,
          onPrimary: AuraColors.textOnGold,
          onSecondary: AuraColors.textPrimary,
          onSurface: AuraColors.textPrimary,
          onError: AuraColors.textPrimary,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AuraColors.backgroundDark,
          foregroundColor: AuraColors.textPrimary,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontFamily: 'Playfair',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AuraColors.textPrimary,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AuraColors.backgroundDark,
          selectedItemColor: AuraColors.gold,
          unselectedItemColor: AuraColors.textMuted,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: AuraTextStyles.navLabel,
          unselectedLabelStyle: AuraTextStyles.navLabel,
        ),
        cardTheme: CardTheme(
          color: AuraColors.backgroundCard,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AuraColors.gold,
            foregroundColor: AuraColors.textOnGold,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            textStyle: AuraTextStyles.button,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AuraColors.gold,
            side: const BorderSide(color: AuraColors.gold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AuraColors.backgroundCardLight,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          hintStyle: AuraTextStyles.body.copyWith(color: AuraColors.textMuted),
        ),
        dividerTheme: const DividerThemeData(
          color: AuraColors.divider,
          thickness: 1,
        ),
      );
}
