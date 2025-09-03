import 'package:cartflow/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final scale = size.width / 375;

    return ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      colorSchemeSeed: AppColors.lightPrimary,
      scaffoldBackgroundColor: AppColors.lightBackground,

      // Text
      textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme).copyWith(
        headlineLarge: TextStyle(fontSize: 32 * scale, fontWeight: FontWeight.bold, color: AppColors.lightTextPrimary),
        headlineMedium: TextStyle(fontSize: 28 * scale, fontWeight: FontWeight.bold, color: AppColors.lightTextPrimary),
        headlineSmall: TextStyle(fontSize: 24 * scale, fontWeight: FontWeight.bold, color: AppColors.lightTextPrimary),
        bodyLarge: TextStyle(fontSize: 16 * scale, color: AppColors.lightTextSecondary),
        bodyMedium: TextStyle(fontSize: 14 * scale, color: AppColors.lightTextSecondary),
        bodySmall: TextStyle(fontSize: 12 * scale, color: Colors.black54),
        labelLarge: TextStyle(fontSize: 14 * scale, fontWeight: FontWeight.w600, color: AppColors.lightTextPrimary),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.lightPrimary,
        foregroundColor: AppColors.lightBackground,
        elevation: 2,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20 * scale, fontWeight: FontWeight.bold, color: AppColors.lightBackground,
        ),
      ),

      inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder()),

      // Cards
      cardTheme: const CardThemeData(
        color: AppColors.lightCard,
        elevation: 4,
        margin: EdgeInsets.all(8),
        shadowColor: Colors.black26,
      ),

      // Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: const WidgetStatePropertyAll(AppColors.lightButton),
          foregroundColor: const WidgetStatePropertyAll(AppColors.lightCard),
          textStyle: WidgetStatePropertyAll(GoogleFonts.poppins(fontSize: 16)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: const WidgetStatePropertyAll(AppColors.lightPrimary),
          textStyle: WidgetStatePropertyAll(GoogleFonts.poppins(fontSize: 14 * scale)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          foregroundColor: const WidgetStatePropertyAll(AppColors.lightPrimary),
          side: const WidgetStatePropertyAll(BorderSide(color: AppColors.lightPrimary)),
          textStyle: WidgetStatePropertyAll(GoogleFonts.poppins(fontSize: 14 * scale)),
        ),
      ),

      // ✅ Bottom navigation picks colors from here
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.lightCard,            // bar background
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.lightPrimary,       // selected label/icon
        unselectedItemColor: AppColors.lightTextSecondary,
        selectedIconTheme: IconThemeData(size: 24),
        unselectedIconTheme: IconThemeData(size: 24),
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500),
        showUnselectedLabels: true,
      ),
    );
  }

  static ThemeData darkTheme(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final scale = size.width / 375;

    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      colorSchemeSeed: AppColors.darkPrimary,
      scaffoldBackgroundColor: AppColors.darkBackground,

      textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme).copyWith(
        headlineLarge: TextStyle(fontSize: 32 * scale, fontWeight: FontWeight.bold, color: AppColors.darkTextPrimary),
        headlineMedium: TextStyle(fontSize: 28 * scale, fontWeight: FontWeight.bold, color: AppColors.darkTextPrimary),
        headlineSmall: TextStyle(fontSize: 24 * scale, fontWeight: FontWeight.bold, color: AppColors.darkTextPrimary),
        bodyLarge: TextStyle(fontSize: 16 * scale, color: AppColors.darkTextSecondary),
        bodyMedium: TextStyle(fontSize: 14 * scale, color: AppColors.darkTextSecondary),
        bodySmall: TextStyle(fontSize: 12 * scale, color: AppColors.darkTextSecondary),
        labelLarge: TextStyle(fontSize: 14 * scale, fontWeight: FontWeight.w600, color: AppColors.darkTextPrimary),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.darkPrimary,
        foregroundColor: AppColors.darkTextPrimary,
        elevation: 2,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20 * scale, fontWeight: FontWeight.bold, color: AppColors.darkTextPrimary,
        ),
      ),

      inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder()),

      cardTheme: const CardThemeData(
        color: AppColors.darkCard,
        elevation: 4,
        margin: EdgeInsets.all(8),
        shadowColor: Colors.black26,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: const WidgetStatePropertyAll(AppColors.darkButton),
          foregroundColor: const WidgetStatePropertyAll(AppColors.darkTextPrimary),
          textStyle: WidgetStatePropertyAll(GoogleFonts.poppins(fontSize: 16)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: const WidgetStatePropertyAll(AppColors.darkPrimary),
          textStyle: WidgetStatePropertyAll(GoogleFonts.poppins(fontSize: 14 * scale)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          foregroundColor: const WidgetStatePropertyAll(AppColors.darkPrimary),
          side: const WidgetStatePropertyAll(BorderSide(color: AppColors.darkPrimary)),
          textStyle: WidgetStatePropertyAll(GoogleFonts.poppins(fontSize: 14 * scale)),
        ),
      ),

      // ✅ Dark bottom nav theme
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.darkCard,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.darkPrimary,
        unselectedItemColor: AppColors.darkTextSecondary,
        selectedIconTheme: IconThemeData(size: 24),
        unselectedIconTheme: IconThemeData(size: 24),
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500),
        showUnselectedLabels: true,
      ),
    );
  }
}
