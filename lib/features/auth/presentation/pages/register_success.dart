import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:share_your_tales/core/routing/route_constant.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/core/utils/custom_button.dart';

class RegisterSuccess extends StatelessWidget {
  const RegisterSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    final lightTheme = Theme.of(context).brightness == Brightness.light;
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              lightTheme
                  ? 'assets/img/congratsLight.png'
                  : 'assets/img/congratsDark.png',
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/icons/check-circle.svg'),
                SizedBox(width: 6),
                Text(
                  'You have been registered',
                  style: textStyles.labelMedium?.copyWith(
                    color: colorStyle.textPrimary,
                  ),
                ),
              ],
            ),
            SizedBox(height: 52),
            CustomButton(
              title: 'Continue',
              onTap: () {
                context.goNamed(RouteConstans.loader);
              },
              isLoading: false,
            ),
          ],
        ),
      ),
    );
  }
}
