import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:share_your_tales/core/routing/route_constant.dart';
import 'package:share_your_tales/core/theme/app_color.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';

class OnboardingRichText extends StatelessWidget {
  const OnboardingRichText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: 'Already have an account? ',
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: Theme.of(context).appColors.textOnColor,
        ),
        children: [
          TextSpan(
            text: 'Log in',
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                context.goNamed(RouteConstans.login);
              },
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              decoration: TextDecoration.underline,
              color: AppColor.lime100,
            ),
          ),
        ],
      ),
    );
  }
}
