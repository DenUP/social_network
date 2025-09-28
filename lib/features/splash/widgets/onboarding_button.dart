import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:share_your_tales/core/extensions/theme_extensions.dart';
import 'package:share_your_tales/core/routing/app_router.dart';
import 'package:share_your_tales/core/theme/app_color.dart';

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
        onPressed: () => context.router.replace(RegisterRoute()),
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
