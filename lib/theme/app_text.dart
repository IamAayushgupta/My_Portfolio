import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_flutter/theme/app_colors.dart';

class AppText {
  AppText._();

  static TextStyle calligraphy({
    double fontSize = 56,
    Color color = AppColors.terracotta,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return GoogleFonts.greatVibes(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: 1.1,
    );
  }

  static TextStyle headline({
    double fontSize = 42,
    Color color = AppColors.espresso,
    FontWeight fontWeight = FontWeight.w700,
    double height = 1.15,
  }) {
    return GoogleFonts.fraunces(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
    );
  }

  static TextStyle title({
    double fontSize = 22,
    Color color = AppColors.espresso,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return GoogleFonts.fraunces(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: 1.25,
    );
  }

  static TextStyle body({
    double fontSize = 16,
    Color color = AppColors.charcoalTan,
    FontWeight fontWeight = FontWeight.w400,
    double height = 1.7,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
    );
  }

  static TextStyle label({
    double fontSize = 13,
    Color color = AppColors.clayGray,
    FontWeight fontWeight = FontWeight.w500,
    double letterSpacing = 0.4,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle button({
    double fontSize = 15,
    Color color = AppColors.white,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
    );
  }

  static TextStyle mono({
    double fontSize = 13,
    Color color = AppColors.charcoalTan,
    FontWeight fontWeight = FontWeight.w500,
  }) {
    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: 1.55,
    );
  }
}
