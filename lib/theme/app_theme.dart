import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primary = Color(0xFF6C5CE7);
  static const Color primaryLight = Color(0xFF8B7FF0);
  static const Color accent = Color(0xFFE17055);
  static const Color success = Color(0xFF00B894);
  static const Color warning = Color(0xFFFDCB6E);
  static const Color info = Color(0xFF74B9FF);

  static const Color sidebarBg = Color(0xFF1A1A2E);
  static const Color sidebarActive = Color(0xFF6C5CE7);
  static const Color sidebarText = Color(0xFFB2BFCE);

  static const Color bgMain = Color(0xFFF4F6FC);
  static const Color bgCard = Color(0xFFFFFFFF);
  static const Color bgCardDark = Color(0xFF16213E);

  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF8395A7);
  static const Color textLight = Color(0xFFDFE6E9);

  static const Color bannerGradientStart = Color(0xFF6C5CE7);
  static const Color bannerGradientEnd = Color(0xFFE17055);

  static const Color rightPanelBg = Color(0xFF16213E);
  static const Color rightPanelCard = Color(0xFF1A2744);
  static const Color birthdayAccent = Color(0xFFFFD93D);
  static const Color anniversaryAccent = Color(0xFFFF6B9D);
}

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ),
      textTheme: GoogleFonts.interTextTheme(),
      scaffoldBackgroundColor: AppColors.bgMain,
    );
  }
}
