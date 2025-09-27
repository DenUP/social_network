import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_your_tales/core/extensions/theme_extensions.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';

class CustomAvatar extends StatelessWidget {
  final String? avatarUrl;
  final String? localAvatar;
  final double radius;
  const CustomAvatar({
    super.key,
    required this.radius,
    this.avatarUrl,
    this.localAvatar,
  });

  @override
  Widget build(BuildContext context) {
    final colorStyle = Theme.of(context).appColors;
    final lightTheme = Theme.of(context).brightness == Brightness.light;

    return CircleAvatar(
      radius: radius,
      backgroundColor: colorStyle.bgTertiary,
      child: localAvatar != null && localAvatar!.isNotEmpty
          ? ClipOval(
              child: Image.file(
                File(localAvatar!),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return SvgPicture.asset(
                    'assets/icons/user.svg',
                    colorFilter: ColorFilter.mode(
                      lightTheme
                          ? colorStyle.iconSecondary
                          : colorStyle.iconPrimary,
                      BlendMode.srcATop,
                    ),
                  );
                },
              ),
            )
          : avatarUrl != null && avatarUrl!.isNotEmpty
          ? ClipOval(
              child: Image.network(
                avatarUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return SvgPicture.asset(
                    'assets/icons/user.svg',
                    colorFilter: ColorFilter.mode(
                      lightTheme
                          ? colorStyle.iconSecondary
                          : colorStyle.iconPrimary,
                      BlendMode.srcATop,
                    ),
                  );
                },
              ),
            )
          : SvgPicture.asset(
              'assets/icons/user.svg',
              colorFilter: ColorFilter.mode(
                lightTheme ? colorStyle.iconSecondary : colorStyle.iconPrimary,
                BlendMode.srcATop,
              ),
            ),
    );
  }
}
