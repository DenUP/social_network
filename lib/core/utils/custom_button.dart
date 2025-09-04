import 'package:flutter/material.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final bool isLoading;
  const CustomButton({
    super.key,
    required this.title,
    required this.onTap,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final lightTheme = Theme.of(context).brightness == Brightness.light;
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          overlayColor: colorStyle.primaryPressed,
          backgroundColor: colorStyle.primaryInitial,
          disabledBackgroundColor: colorStyle.primaryDisabled,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(21),
            side: BorderSide.none,
          ),
        ),
        onPressed: onTap,
        child: isLoading
            ? CircularProgressIndicator(
                strokeWidth: 2,
                color: colorStyle.iconContrast,
              )
            : Text(
                title,
                style: textStyles.bodyMedium?.copyWith(
                  color: onTap == null
                      ? colorStyle.textDisable
                      : lightTheme
                      ? colorStyle.textContrast
                      : colorStyle.textAccent,
                ),
              ),
      ),
    );
  }
}
