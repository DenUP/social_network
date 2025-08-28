import 'dart:ui';

abstract class AppColorScheme {
  // Background
  Color get bgPrimary;
  Color get bgSeconday;
  Color get bgTertiary;
  Color get bgOverlay;

  // Border
  Color get borderDefault;
  Color get borderAccent;
  Color get borderDisable;
  Color get borderPositive;
  Color get borderNegative;
  Color get borderUnderline;

  // Text
  Color get textPrimary;
  Color get textSecondary;
  Color get textTertiary;
  Color get textContrast;
  Color get textOnColor;
  Color get textAccent;
  Color get textPositive;
  Color get textNegative;
  Color get textDisable;

  // Icon

  Color get iconPrimary;
  Color get iconSecondary;
  Color get iconTertiary;
  Color get iconContrast;
  Color get iconOnColour;
  Color get iconAccent;
  Color get iconPositive;
  Color get iconNegative;
  Color get iconDisable;
  Color get iconInitial;

  // Control
  Color get primaryInitial;
  Color get primaryLoading;
  Color get primaryPressed;
  Color get primaryDisabled;
  Color get negativeUniversal;
  Color get secondaryInitial;
  Color get secondaryLoading;
  Color get secondaryPressed;
  Color get secondaryDisabled;
  Color get textButtonInitial;
  Color get textButtonPressed;
  Color get textButtonDisabled;
  Color get textButtonAccentInitial;
  Color get textButtonAccentPressed;
  Color get textButtonAccentDisabled;
}
