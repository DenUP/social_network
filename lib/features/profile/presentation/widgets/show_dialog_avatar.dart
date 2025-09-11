import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';

void showDialogAvatar(BuildContext context) {
  final colorStyle = Theme.of(context).appColors;
  final textStyles = Theme.of(context).textTheme;

  final lightTheme = Theme.of(context).brightness == Brightness.light;

  showCupertinoModalPopup(
    context: context,
    builder: (context) {
      return CupertinoTheme(
        data: CupertinoThemeData(
          scaffoldBackgroundColor: colorStyle.bgOverlay,
          brightness: lightTheme ? Brightness.light : Brightness.dark,
        ),
        child: CupertinoActionSheet(
          actions: [
            CupertinoActionSheetAction(
              onPressed: () {},
              child: Text(
                'Take a photo',
                style: textStyles.bodyMedium?.copyWith(
                  color: colorStyle.textAccent,
                ),
              ),
            ),
            CupertinoActionSheetAction(
              onPressed: () {},
              child: Text(
                'Choose from the library',
                style: textStyles.bodyMedium?.copyWith(
                  color: colorStyle.textAccent,
                ),
              ),
            ),
            CupertinoActionSheetAction(
              onPressed: () {},
              child: Text(
                'Delete photo',
                style: textStyles.bodyMedium?.copyWith(
                  color: colorStyle.textNegative,
                ),
              ),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              'Cancel',
              style: textStyles.bodyMedium?.copyWith(
                color: colorStyle.textAccent,
              ),
            ),
          ),
        ),
      );
    },
  );
}
