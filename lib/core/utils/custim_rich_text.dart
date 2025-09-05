import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';

class CustimRichText extends StatelessWidget {
  final String text;
  final String buttonText;
  final String routeConstans;
  const CustimRichText({
    super.key,
    required this.text,
    required this.buttonText,
    required this.routeConstans,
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
                ..onTap = () {
                  context.goNamed(routeConstans);
                },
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
