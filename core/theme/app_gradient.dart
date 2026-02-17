import 'package:app_name/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class MyGradient {
  //==============================================================
  //  BACKGROUND – Dark Screen Gradient
  //==============================================================
  static const LinearGradient blueDarkGradient = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [
      AppColors.black,
      AppColors.grey,
    ],
  );

  //==============================================================
  //  PRIMARY BUTTON GRADIENT
  //==============================================================
  static const LinearGradient primaryButtonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFFE31B63), // Pink/Red
      Color(0xFFFF8A00), // Orange
      Color(0xFF07C3E6), // Cyan/Blue
    ],
  );

  //==============================================================
  //  DARK BUTTON GRADIENT (Google / Email style)
  //==============================================================
  static const LinearGradient darkButtonGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColors.greyButton1, // #4F4F4F
      AppColors.greyButton2, // #131313
    ],
  );
  //==============================================================

  static LinearGradient coloredGradient = LinearGradient(
      begin: AlignmentGeometry.topLeft,
      end: AlignmentGeometry.bottomRight,
      colors: [
        AppColors.startColor,
        AppColors.middleColor,
        AppColors.endColor,
      ]);
  static RadialGradient radicalGradient = RadialGradient(radius: 0.8, colors: [
    AppColors.white.withValues(alpha: 0.2),
    AppColors.white.withValues(alpha: 0),
  ]);
  static LinearGradient blackGradient = LinearGradient(colors: [
    AppColors.bgDark,
    AppColors.bgDark,
    AppColors.bgDark,
    AppColors.blackGradient2,
    AppColors.blackGradient2,
    AppColors.blackGradient2,
    AppColors.blackGradient1.withValues(alpha: 0.5),
    AppColors.blackGradient1.withValues(alpha: 0.5),
    AppColors.blackGradient1.withValues(alpha: 0.5),
    Colors.transparent,
  ], begin: AlignmentGeometry.bottomCenter, end: AlignmentGeometry.topCenter);
  static LinearGradient blackGradient2 = LinearGradient(colors: [
    AppColors.blackGradient2,
    AppColors.blackGradient2,
    AppColors.blackGradient2,
    AppColors.blackGradient2,
    AppColors.blackGradient1.withValues(alpha: 0.5),
    // AppColors.blackGradient1.withValues(alpha: 0.5),
    Colors.transparent,
  ], begin: AlignmentGeometry.bottomCenter, end: AlignmentGeometry.topCenter);
}
