import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.deepSpace,
    primaryColor: AppColors.starGold,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
    ),
    fontFamily: 'Poppins',
    cardColor: AppColors.cosmicBlue,
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: AppColors.starlightWhite),
      bodySmall: TextStyle(color: AppColors.moonlightGray),
    ),
    iconTheme: const IconThemeData(color: AppColors.dimStar),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.starGold,
      foregroundColor: AppColors.deepSpace,
    ),
  );
}

//Color Palette
class AppColors {
  // Primary Colors
  static const Color deepSpace = Color(0xFF0F081F); // primary background
  static const Color cosmicBlue = Color(0xFF1E1B3D); // cards / secondary surface
  static const Color nebulaPurple = Color(0xFF2D2654); // elevated surfaces
  static const Color stellarViolet = Color(0xFF4A2B7C); // borders, dividers

  // Accent Colors
  static const Color starGold = Color(0xFFF4B860); // rating stars, primary actions
  static const Color cosmicPink = Color(0xFFE879F9); // favourites, special tags
  static const Color auroraCyan = Color(0xFF22D3EE); // links, info
  static const Color galaxyLavender = Color(0xFFA78BFA); // secondary badges

  // Text Colors
  static const Color starlightWhite = Color(0xFFF8FAFC); // primary text
  static const Color moonlightGray = Color(0xFFCBD5E1); // descriptions
  static const Color dimStar = Color(0xFF94A3B8); // tertiary
  static const Color darkMatter = Color(0xFF1E293B); // text on light bg

  // Status Colors
  static const Color supernovaGreen = Color(0xFF34D399);
  static const Color solarOrange = Color(0xFFFB923C);
  static const Color redGiant = Color(0xFFF87171);
  static const Color blueDwarf = Color(0xFF60A5FA);
}
