/* FILIPE BARBOSA DOS SANTOS, LUCAS GABRIEL GONÇALVES GOMES, VINICIUS BARBOSA DA SILVA, 
FELIPE QUEIROZ, LAURO WENDERSSON FERREIRA BRABO, LUIZ GOMIDES */

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_page.dart';

void main() => runApp(const MyApp());

class AppColors {
  static const cream = Color(0xFFFEFAE0);
  static const primaryGreen = Color(0xFF4B5320);
  static const secondaryGreen = Color(0xFF676F53);
  static const textDark = Color(0xFF1B1B1B);
  static const cardBorder = Color(0x33000000);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.cream,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryGreen,
        brightness: Brightness.light,
        primary: AppColors.primaryGreen,
        secondary: AppColors.secondaryGreen,
        surface: Colors.white,
      ),
      textTheme: GoogleFonts.darkerGrotesqueTextTheme(
        ThemeData.light().textTheme,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(
        textTheme: base.textTheme.copyWith(
          headlineLarge: GoogleFonts.darkerGrotesque(
            fontSize: 42,
            fontWeight: FontWeight.w800,
            height: 1.05,
            color: AppColors.textDark,
          ),
          titleLarge: GoogleFonts.darkerGrotesque(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
          bodyLarge: GoogleFonts.darkerGrotesque(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            height: 1.35,
            color: AppColors.textDark,
          ),
        ),
      ),
      home: const LoginPage(),
    );
  }
}