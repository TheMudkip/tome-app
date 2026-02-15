import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TomeTheme {
  // Primary colors - parchment/fantasy feel
  static const Color primaryColor = Color(0xFF8B4513); // Saddle brown
  static const Color primaryContainer = Color(0xFFD4A574);
  static const Color onPrimaryContainer = Color(0xFF3D2314);
  
  // Secondary colors
  static const Color secondaryColor = Color(0xFF1E3A5F); // Dark blue
  static const Color secondaryContainer = Color(0xFF4A6FA5);
  
  // Tertiary (accent)
  static const Color tertiaryColor = Color(0xFF6B4423);
  static const Color tertiaryContainer = Color(0xFF9B6B3D);
  
  // Surface colors
  static const Color surfaceColor = Color(0xFFFDF5E6); // Old lace
  static const Color surfaceVariant = Color(0xFFF0E6D2);
  static const Color onSurface = Color(0xFF1C1B1F);
  static const Color onSurfaceVariant = Color(0xFF49454F);
  
  // Background
  static const Color backgroundColor = Color(0xFFFFFBFE);
  static const Color onBackground = Color(0xFF1C1B1F);
  
  // Error
  static const Color errorColor = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  
  // Semantic colors for D&D
  static const Color healthColor = Color(0xFFD32F2F);
  static const Color tempHealthColor = Color(0xFF1976D2);
  static const Color manaColor = Color(0xFF3F51B5);
  static const Color experienceColor = Color(0xFF388E3C);
  static const Color proficiencyColor = Color(0xFFFF8F00);
  
  // Ability score colors
  static const Map<String, Color> abilityColors = {
    'Strength': Color(0xFFD32F2F),
    'Dexterity': Color(0xFF388E3C),
    'Constitution': Color(0xFFF57C00),
    'Intelligence': Color(0xFF1976D2),
    'Wisdom': Color(0xFF7B1FA2),
    'Charisma': Color(0xFFE91E63),
  };

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.light,
      primary: primaryColor,
      onPrimary: Colors.white,
      primaryContainer: primaryContainer,
      onPrimaryContainer: onPrimaryContainer,
      secondary: secondaryColor,
      onSecondary: Colors.white,
      secondaryContainer: secondaryContainer,
      tertiary: tertiaryColor,
      tertiaryContainer: tertiaryContainer,
      surface: surfaceColor,
      onSurface: onSurface,
      surfaceContainerHighest: surfaceVariant,
      error: errorColor,
      onError: onError,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: GoogleFonts.notoSansTextTheme(),
      appBarTheme: AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.notoSans(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      cardTheme: CardTheme(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: surfaceColor,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: const BorderSide(color: primaryColor),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceVariant.withOpacity(0.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: errorColor),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surfaceColor,
        indicatorColor: primaryContainer,
        labelTextStyle: WidgetStateProperty.all(
          GoogleFonts.notoSans(fontSize: 12),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surfaceVariant,
        selectedColor: primaryContainer,
        labelStyle: GoogleFonts.notoSans(fontSize: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: Colors.grey.shade300,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: onSurface,
        contentTextStyle: GoogleFonts.notoSans(color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static ThemeData get darkTheme {
    // Dark theme with fantasy colors
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.dark,
      primary: primaryContainer,
      onPrimary: onPrimaryContainer,
      primaryContainer: primaryColor,
      onPrimaryContainer: Colors.white,
      secondary: secondaryContainer,
      onSecondary: Colors.white,
      secondaryContainer: secondaryColor,
      tertiary: tertiaryContainer,
      tertiaryContainer: tertiaryColor,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: GoogleFonts.notoSansTextTheme(ThemeData.dark().textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: true,
      ),
    );
  }
}
