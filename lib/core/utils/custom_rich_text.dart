import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:share_your_tales/core/extensions/theme_extensions.dart';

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
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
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
                ..onTap = () => context.router.push(route),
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
