import 'package:flutter/material.dart';
import 'package:share_your_tales/core/theme/app_color.dart';
import 'package:share_your_tales/core/theme/domain/app_color_scheme.dart';

class DarkColorScheme implements AppColorScheme {
  @override
  Color get bgPrimary => AppColor.grayscale800;

  @override
  Color get bgSeconday => AppColor.grayscale700;

  @override
  Color get bgTertiary => AppColor.grayscale600;

  @override
  Color get bgOverlay => AppColor.grayscale600_80;

  // Border

  @override
  Color get borderDefault => AppColor.grayscale500;

  @override
  Color get borderAccent => AppColor.grayscale0;

  @override
  Color get borderDisable => AppColor.grayscale600;

  @override
  Color get borderPositive => AppColor.lime250;

  @override
  Color get borderNegative => AppColor.red500;

  @override
  Color get borderUnderline => AppColor.lime100;

  // Text

  @override
  Color get textPrimary => AppColor.grayscale0;

  @override
  Color get textSecondary => AppColor.grayscale400;

  @override
  Color get textTertiary => AppColor.grayscale500;

  @override
  Color get textContrast => AppColor.grayscale800;

  @override
  Color get textOnColor => AppColor.grayscale0;

  @override
  Color get textAccent => AppColor.lime100;

  @override
  Color get textPositive => AppColor.lime100;

  @override
  Color get textNegative => AppColor.red500;

  @override
  Color get textDisable => AppColor.grayscale500;

  // Icon

  @override
  Color get iconPrimary => AppColor.grayscale0;

  @override
  Color get iconSecondary => AppColor.grayscale200;

  @override
  Color get iconTertiary => AppColor.grayscale500;

  @override
  Color get iconContrast => AppColor.grayscale800;

  @override
  Color get iconOnColour => AppColor.grayscale0;

  @override
  Color get iconAccent => AppColor.lime100;

  @override
  Color get iconPositive => AppColor.lime100;

  @override
  Color get iconNegative => AppColor.red500;

  @override
  Color get iconDisable => AppColor.grayscale500;

  @override
  Color get iconInitial => AppColor.grayscale600;

  // Control

  @override
  Color get primaryInitial => AppColor.grayscale600;

  @override
  Color get primaryLoading => AppColor.grayscale600;

  @override
  Color get primaryPressed => AppColor.lime100;

  @override
  Color get primaryDisabled => AppColor.grayscale600;

  @override
  Color get negativeUniversal => AppColor.red500;

  @override
  Color get secondaryInitial => AppColor.grayscale800;

  @override
  Color get secondaryLoading => AppColor.grayscale800;

  @override
  Color get secondaryPressed => AppColor.lime100;

  @override
  Color get secondaryDisabled => AppColor.grayscale800;

  @override
  Color get textButtonInitial => AppColor.grayscale0;

  @override
  Color get textButtonPressed => AppColor.lime100;

  @override
  Color get textButtonDisabled => AppColor.grayscale500;

  @override
  Color get textButtonAccentInitial => AppColor.lime100;

  @override
  Color get textButtonAccentPressed => AppColor.lime500;

  @override
  Color get textButtonAccentDisabled => AppColor.grayscale500;
}
