import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:share_your_tales/core/routing/route_constant.dart';
import 'package:share_your_tales/core/theme/app_color.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';

class OnboardingButton extends StatelessWidget {
  const OnboardingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.grayscale600,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(21),
          ),
        ),
        onPressed: () => context.goNamed(RouteConstans.register),
        child: Text(
          'Create an account',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).appColors.textAccent,
          ),
        ),
      ),
    );
  }
}
