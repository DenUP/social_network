import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:share_your_tales/core/extensions/context_extensions.dart';

class CustomRichText extends StatelessWidget {
  final String text;
  final String buttonText;
  final PageRouteInfo route;
  const CustomRichText({
    super.key,
    required this.text,
    required this.buttonText,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    final colorStyle = context.appColors;
    final textStyles = context.textStyles;
    return Center(
      child: RichText(
        textAlign: TextAlign.center,
        textWidthBasis: TextWidthBasis.longestLine,
        text: TextSpan(
          text: '$text ',
          style: textStyles.labelMedium?.copyWith(
            color: colorStyle.textPrimary,
          ),
          children: [
            TextSpan(
              text: buttonText,
              recognizer: TapGestureRecognizer()
                ..onTap = () => context.router.replace(route),
              style: textStyles.bodyMedium?.copyWith(
                decoration: TextDecoration.underline,
                color: colorStyle.textAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
