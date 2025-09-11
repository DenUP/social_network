import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';

class CustomAvatar extends StatelessWidget {
  final String? avatarUrl;
  final double radius;
  const CustomAvatar({
    super.key,
    required this.avatarUrl,
    required this.radius,
  });

  @override
  Widget build(BuildContext context) {
    final colorStyle = Theme.of(context).appColors;
    final lightTheme = Theme.of(context).brightness == Brightness.light;

    return CircleAvatar(
      radius: radius,
      backgroundColor: colorStyle.bgTertiary,
      child: avatarUrl != null && avatarUrl!.isNotEmpty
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
