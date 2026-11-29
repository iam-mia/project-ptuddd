import 'package:flutter/material.dart';

/// Bảng màu Playful EdTech (Warm Cream & Coral) cho TLU PeerLearn.
class AppColors {
  static const Color creamBg = Color(0xFFFBF5EE);
  static const Color creamSurface = Color(0xFFF5ECE1);
  static const Color warmBorder = Color(0xFFEBE0D4);
  static const Color cardWhite = Color(0xFFFFFFFF);

  static const Color coral = Color(0xFFEE5D4B);
  static const Color coralLight = Color(0xFFFEECE9);
  static const Color coralDark = Color(0xFFC94030);

  static const Color inkDark = Color(0xFF1F2430);
  static const Color inkMuted = Color(0xFF6B7280);

  static const Color subjectBlue = Color(0xFF3B82F6);
  static const Color subjectMint = Color(0xFF5EC2A2);
  static const Color subjectPurple = Color(0xFF7C68EE);
  static const Color subjectPink = Color(0xFFD94B8B);
  static const Color subjectGreen = Color(0xFF58B947);
  static const Color subjectAmber = Color(0xFFE69F1D);

  static const List<Color> subjectPalette = [
    subjectBlue,
    subjectMint,
    subjectPurple,
    subjectPink,
    subjectGreen,
    subjectAmber,
  ];

  static Color colorForKey(String key) {
    return subjectPalette[key.hashCode.abs() % subjectPalette.length];
  }
}

class AppTheme {
  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.coral,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.coral,
      onPrimary: Colors.white,
      secondary: AppColors.subjectMint,
      onSecondary: Colors.white,
      primaryContainer: AppColors.coralLight,
      onPrimaryContainer: AppColors.coralDark,
      secondaryContainer: const Color(0xFFE6F6F0),
      onSecondaryContainer: const Color(0xFF1D6B53),
      surface: AppColors.cardWhite,
      onSurface: AppColors.inkDark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.creamBg,
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.creamBg,
        foregroundColor: AppColors.inkDark,
        titleTextStyle: TextStyle(
          color: AppColors.inkDark,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: AppColors.cardWhite,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.warmBorder),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.cardWhite,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cardWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.warmBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.warmBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.coral, width: 1.6),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.coral,
          foregroundColor: Colors.white,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.inkDark,
          side: const BorderSide(color: AppColors.warmBorder),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.coral,
        foregroundColor: Colors.white,
        shape: StadiumBorder(),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.creamSurface,
        selectedColor: AppColors.coralLight,
        side: BorderSide.none,
        shape: const StadiumBorder(),
        labelStyle: const TextStyle(color: AppColors.inkDark, fontSize: 12),
      ),
    );
  }
}
