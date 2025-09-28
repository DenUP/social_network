import 'package:flutter/material.dart';
import 'package:share_your_tales/core/theme/app_color.dart';
import 'package:share_your_tales/core/theme/domain/app_color_scheme.dart';

class LightColorScheme implements AppColorScheme {
  // Background

  @override
  Color get bgPrimary => AppColor.grayscale0;

  @override
  Color get bgSeconday => AppColor.grayscale100;

  @override
  Color get bgTertiary => AppColor.grayscale200;

  @override
  Color get bgOverlay => AppColor.grayscale600_80;

  // Border

  @override
  Color get borderDefault => AppColor.lime250;

  @override
  Color get borderAccent => AppColor.grayscale800;

  @override
  Color get borderDisable => AppColor.grayscale400;

  @override
  Color get borderPositive => AppColor.lime250;

  @override
  Color get borderNegative => AppColor.red500;

  @override
  Color get borderUnderline => AppColor.lime250;

  // Text

  @override
  Color get textPrimary => AppColor.grayscale800;

  @override
  Color get textSecondary => AppColor.grayscale400;

  @override
  Color get textTertiary => AppColor.grayscale200;

  @override
  Color get textContrast => AppColor.grayscale0;

  @override
  Color get textOnColor => AppColor.grayscale0;

  @override
  Color get textAccent => AppColor.lime250;

  @override
  Color get textPositive => AppColor.lime250;

  @override
  Color get textNegative => AppColor.red500;

  @override
  Color get textDisable => AppColor.grayscale500;

  // Icon

  @override
  Color get iconPrimary => AppColor.grayscale800;

  @override
  Color get iconSecondary => AppColor.grayscale400;

  @override
  Color get iconTertiary => AppColor.grayscale200;

  @override
  Color get iconContrast => AppColor.grayscale0;

  @override
  Color get iconOnColour => AppColor.grayscale0;

  @override
  Color get iconAccent => AppColor.lime250;

  @override
  Color get iconPositive => AppColor.lime250;

  @override
  Color get iconNegative => AppColor.red500;

  @override
  Color get iconDisable => AppColor.grayscale500;

  @override
  Color get iconInitial => AppColor.grayscale300;

  // Control

  @override
  Color get primaryInitial => AppColor.lime250;

  @override
  Color get primaryLoading => AppColor.lime250;

  @override
  Color get primaryPressed => AppColor.lime500;

  @override
  Color get primaryDisabled => AppColor.grayscale200;

  @override
  Color get negativeUniversal => AppColor.red500;

  @override
  Color get secondaryInitial => AppColor.grayscale0;

  @override
  Color get secondaryLoading => AppColor.grayscale0;

  @override
  Color get secondaryPressed => AppColor.lime250;

  @override
  Color get secondaryDisabled => AppColor.grayscale200;

  @override
  Color get textButtonInitial => AppColor.grayscale800;

  @override
  Color get textButtonPressed => AppColor.lime500;

  @override
  Color get textButtonDisabled => AppColor.grayscale200;

  @override
  Color get textButtonAccentInitial => AppColor.lime250;

  @override
  Color get textButtonAccentPressed => AppColor.lime500;

  @override
  Color get textButtonAccentDisabled => AppColor.grayscale200;
}
