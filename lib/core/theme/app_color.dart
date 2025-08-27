import 'package:flutter/material.dart';

abstract class AppColor {
  // GrayScale

  static const Color grayscale0 = Color(0xFFFFFFFF);
  static const Color grayscale100 = Color(0xFFF4F5F4);
  static const Color grayscale200 = Color(0xFFDEDEDE);
  static const Color grayscale300 = Color(0xFFCFCFCF);
  static const Color grayscale400 = Color(0xFF9B9B9B);
  static const Color grayscale500 = Color(0xFF696969);
  static const Color grayscale600 = Color(0xFF303030);
  static final Color grayscale600_80 = grayscale600.withValues(alpha: 0.8);
  static const Color grayscale700 = Color(0xFF1B1B1B);
  static const Color grayscale800 = Color(0xFF131313);

  // Lime
  static const Color lime100 = Color(0xFFB8DE64);
  static const Color lime250 = Color(0xFF87B71F);
  static const Color lime500 = Color(0xFF618909);

  // Green
  static const Color green500 = Color(0xFF75C537);

  // Red

  static const Color red500 = Color(0xFFC2534C);
}
