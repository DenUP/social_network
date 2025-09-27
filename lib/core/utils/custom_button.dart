import 'package:flutter/material.dart';
import 'package:share_your_tales/core/extensions/context_extensions.dart';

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
    final lightTheme = context.isLight;
    final colorStyle = context.appColors;
    final textStyles = context.textStyles;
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
                  color: _colorOnTap(context),
                ),
              ),
      ),
    );
  }

  Color _colorOnTap(BuildContext context) {
    final colorStyle = context.appColors;
    final lightTheme = context.isLight;
    if (onTap == null) {
      return colorStyle.textDisable;
    }
    return lightTheme ? colorStyle.textContrast : colorStyle.textAccent;
  }
}
