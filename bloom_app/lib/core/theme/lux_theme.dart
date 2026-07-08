import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/colors.dart';

final ThemeData luxTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.luxAccent,
    secondary: AppColors.luxAccent,
    surface: AppColors.luxBackground,
    error: Color(0xFFFFB4AB),
  ),
  scaffoldBackgroundColor: AppColors.luxBackground,
  textTheme: GoogleFonts.workSansTextTheme(
    ThemeData.dark().textTheme,
  ).copyWith(
    displayLarge: GoogleFonts.cormorantGaramond(color: AppColors.luxText),
    displayMedium: GoogleFonts.cormorantGaramond(color: AppColors.luxText),
    displaySmall: GoogleFonts.cormorantGaramond(color: AppColors.luxText),
    headlineLarge: GoogleFonts.cormorantGaramond(
      fontWeight: FontWeight.bold,
      color: AppColors.luxText,
    ),
    headlineMedium: GoogleFonts.cormorantGaramond(
      fontWeight: FontWeight.bold,
      color: AppColors.luxText,
    ),
    headlineSmall: GoogleFonts.cormorantGaramond(
      fontWeight: FontWeight.bold,
      color: AppColors.luxText,
    ),
    titleLarge: GoogleFonts.cormorantGaramond(
      fontWeight: FontWeight.w600,
      color: AppColors.luxText,
    ),
    titleMedium: GoogleFonts.cormorantGaramond(
      fontWeight: FontWeight.w600,
      color: AppColors.luxText,
    ),
    titleSmall: GoogleFonts.cormorantGaramond(
      fontWeight: FontWeight.w600,
      color: AppColors.luxText,
    ),
    bodyLarge: GoogleFonts.workSans(color: AppColors.luxText),
    bodyMedium: GoogleFonts.workSans(color: AppColors.luxText.withValues(alpha: 0.7)),
    bodySmall: GoogleFonts.workSans(color: AppColors.luxText.withValues(alpha: 0.5)),
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.luxBackground,
    surfaceTintColor: AppColors.luxBackground,
    titleTextStyle: GoogleFonts.cormorantGaramond(
      color: AppColors.luxText,
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
  ),
);
