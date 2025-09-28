import 'package:flutter/material.dart';
import 'package:share_your_tales/core/extensions/theme_extensions.dart';
import 'package:share_your_tales/core/theme/domain/app_color_scheme.dart';

extension AppContext on BuildContext {
  AppColorScheme get appColors => Theme.of(this).appColors;
  TextTheme get textStyles => Theme.of(this).textTheme;
  bool get isLight => Theme.of(this).isLight;
  bool get isDark => Theme.of(this).isDark;
}
