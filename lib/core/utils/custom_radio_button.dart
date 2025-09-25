import 'package:flutter/material.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';

class CustomRadioButton extends StatelessWidget {
  final String title;
  final Function() onTap;
  final int value;
  const CustomRadioButton({
    super.key,
    required this.title,
    required this.onTap,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final lightTheme = Theme.of(context).brightness == Brightness.light;
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;

    return Transform.translate(
      offset: Offset(-6, 0),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Radio<int>(
              value: value,
              activeColor: lightTheme
                  ? colorStyle.primaryPressed
                  : colorStyle.iconAccent,

              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            SizedBox(width: 8),
            Text(
              title,
              style: textStyles.labelMedium?.copyWith(
                color: colorStyle.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
