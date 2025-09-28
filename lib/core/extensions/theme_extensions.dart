import 'package:flutter/material.dart';
import 'package:share_your_tales/core/theme/data/dark_color_scheme.dart';
import 'package:share_your_tales/core/theme/data/light_color_scheme.dart';
import 'package:share_your_tales/core/theme/domain/app_color_scheme.dart';

extension AppTheme on ThemeData {
  AppColorScheme get appColors =>
      brightness == Brightness.light ? LightColorScheme() : DarkColorScheme();
  bool get isLight => brightness == Brightness.light;
  bool get isDark => brightness == Brightness.dark;
}
