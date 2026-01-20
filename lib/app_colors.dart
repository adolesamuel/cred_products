import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppColors {
  //Black
  static const black202 = Color(0xFF20294A);

  //BLue
  static const blueF1F = Color(0xFFF1F3FE);
  static const blue949 = Color(0xFF9494B8);
  static const blueF45 = Color(0xFFF4F5FE);
  static const blueB3B = Color(0xFFB3B3CC);
  static const primary = Color(0xFF274FED);
}

class Constants {
  static final horizontalPadding = EdgeInsets.symmetric(horizontal: 16.w);
}

extension ColorEx on Color {
  Color withO(double opacity) {
    return withAlpha((255.0 * opacity).round());
  }
}
