import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const rose = Color(0xFFFF6B9D);
  static const roseLight = Color(0xFFFFB3D1);
  static const rosePale = Color(0xFFFFF0F5);
  static const gold = Color(0xFFFFD700);
  static const goldLight = Color(0xFFFFF8D6);
  static const lavender = Color(0xFFC4A0F5);
  static const lavenderLight = Color(0xFFF3EEFF);
  static const mint = Color(0xFF7ECFA0);
  static const mintLight = Color(0xFFE8F8EE);
  static const peach = Color(0xFFFFB07C);
  static const sky = Color(0xFF87CEEB);
  static const dark = Color(0xFF3D2B3D);
  static const textMain = Color(0xFF5C3D5C);
  static const background = Color(0xFFFFF0F8);
  static const white = Color(0xFFFFFFFF);
}

class AppTheme {
  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.rose,
          surface: AppColors.background,
        ),
        textTheme: GoogleFonts.notoSansJpTextTheme().copyWith(
          displayLarge: GoogleFonts.zenMaruGothic(
            fontWeight: FontWeight.w900,
            color: AppColors.dark,
          ),
          displayMedium: GoogleFonts.zenMaruGothic(
            fontWeight: FontWeight.w900,
            color: AppColors.dark,
          ),
          headlineLarge: GoogleFonts.zenMaruGothic(
            fontWeight: FontWeight.w900,
            color: AppColors.dark,
          ),
          headlineMedium: GoogleFonts.zenMaruGothic(
            fontWeight: FontWeight.w700,
            color: AppColors.dark,
          ),
          titleLarge: GoogleFonts.zenMaruGothic(
            fontWeight: FontWeight.w700,
            color: AppColors.dark,
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.dark,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: GoogleFonts.zenMaruGothic(
            fontWeight: FontWeight.w900,
            fontSize: 18,
            color: AppColors.dark,
          ),
        ),
      );
}
