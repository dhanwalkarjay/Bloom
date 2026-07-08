import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/colors.dart';

final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorScheme: const ColorScheme.light(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    surface: AppColors.background,
    error: Color(0xFFBA1A1A),
  ),
  scaffoldBackgroundColor: AppColors.background,
  textTheme: GoogleFonts.workSansTextTheme(
    ThemeData.light().textTheme,
  ).copyWith(
    displayLarge: GoogleFonts.cormorantGaramond(color: AppColors.textPrimary),
    displayMedium: GoogleFonts.cormorantGaramond(color: AppColors.textPrimary),
    displaySmall: GoogleFonts.cormorantGaramond(color: AppColors.textPrimary),
    headlineLarge: GoogleFonts.cormorantGaramond(
      fontWeight: FontWeight.bold,
      color: AppColors.textPrimary,
    ),
    headlineMedium: GoogleFonts.cormorantGaramond(
      fontWeight: FontWeight.bold,
      color: AppColors.textPrimary,
    ),
    headlineSmall: GoogleFonts.cormorantGaramond(
      fontWeight: FontWeight.bold,
      color: AppColors.textPrimary,
    ),
    titleLarge: GoogleFonts.cormorantGaramond(
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
    ),
    titleMedium: GoogleFonts.cormorantGaramond(
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
    ),
    titleSmall: GoogleFonts.cormorantGaramond(
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
    ),
    bodyLarge: GoogleFonts.workSans(color: AppColors.textPrimary),
    bodyMedium: GoogleFonts.workSans(color: AppColors.textSecondary),
    bodySmall: GoogleFonts.workSans(color: AppColors.textSecondary),
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.background,
    surfaceTintColor: AppColors.background,
    titleTextStyle: GoogleFonts.cormorantGaramond(
      color: AppColors.textPrimary,
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
  ),
);
