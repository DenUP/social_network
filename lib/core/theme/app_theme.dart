import 'package:flutter/material.dart';
import 'package:share_your_tales/core/theme/app_text.dart';
import 'package:share_your_tales/core/theme/data/dark_color_scheme.dart';
import 'package:share_your_tales/core/theme/data/light_color_scheme.dart';
import 'package:share_your_tales/core/theme/domain/app_color_scheme.dart';

extension AppTheme on ThemeData {
  AppColorScheme get appColors =>
      brightness == Brightness.light ? LightColorScheme() : DarkColorScheme();
}

ThemeData createLightTheme() => ThemeData.light().copyWith(
  colorScheme: ColorScheme.light(
    primary: LightColorScheme().primaryInitial,
    secondary: LightColorScheme().secondaryInitial,
    surface: LightColorScheme().bgSeconday,
    error: LightColorScheme().negativeUniversal,
    onPrimary: LightColorScheme().textOnColor,
    onSecondary: LightColorScheme().textOnColor,
    onSurface: LightColorScheme().textPrimary,
    onError: LightColorScheme().textNegative,
  ),
  brightness: Brightness.light,
  scaffoldBackgroundColor: LightColorScheme().bgPrimary,
  appBarTheme: AppBarTheme(
    backgroundColor: LightColorScheme().bgPrimary,
    scrolledUnderElevation: 0,
  ),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: LightColorScheme().iconAccent,
    selectionColor: LightColorScheme().iconAccent.withValues(alpha: 0.8),
  ),
  // Так как цвет по умолчанию всегда белые то не видно
  textTheme: appText.apply(
    bodyColor: LightColorScheme().textPrimary,
    displayColor: LightColorScheme().textPrimary,
  ),
);

ThemeData createDarkTheme() => ThemeData.dark().copyWith(
  colorScheme: ColorScheme.dark(
    primary: DarkColorScheme().primaryInitial,
    secondary: DarkColorScheme().secondaryInitial,
    surface: DarkColorScheme().bgSeconday,
    error: DarkColorScheme().negativeUniversal,
    onPrimary: DarkColorScheme().textOnColor,
    onSecondary: DarkColorScheme().textOnColor,
    onSurface: DarkColorScheme().textPrimary,
    onError: DarkColorScheme().textNegative,
  ),
  primaryColor: DarkColorScheme().bgPrimary,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: DarkColorScheme().bgPrimary,
  appBarTheme: AppBarTheme(backgroundColor: DarkColorScheme().bgPrimary),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: DarkColorScheme().iconAccent,
    selectionColor: DarkColorScheme().iconAccent.withValues(alpha: 0.8),
    selectionHandleColor: DarkColorScheme().iconAccent,
  ),
  // Так как цвет по умолчанию всегда белые то не видно
  textTheme: appText.apply(
    bodyColor: DarkColorScheme().textPrimary,
    displayColor: DarkColorScheme().textPrimary,
  ),
);
