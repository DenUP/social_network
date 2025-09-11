import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';

Future<DateTime?> showDataPicker(BuildContext context) {
  final colorStyle = Theme.of(context).appColors;
  final textStyles = Theme.of(context).textTheme;

  final lightTheme = Theme.of(context).brightness == Brightness.light;

  DateTime selectedDate = DateTime.now();

  return showCupertinoModalPopup<DateTime>(
    context: context,
    builder: (context) {
      return Center(
        child: CupertinoTheme(
          data: CupertinoThemeData(
            scaffoldBackgroundColor: colorStyle.bgOverlay,
            brightness: lightTheme ? Brightness.light : Brightness.dark,
          ),
          child: CupertinoActionSheet(
            message: Text(
              'Pick the date of your birth',
              style: textStyles.titleMedium?.copyWith(
                color: colorStyle.textSecondary,
              ),
            ),
            actions: [
              SizedBox(
                height: 200,
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  dateOrder: DatePickerDateOrder.dmy,
                  initialDateTime: DateTime(2000, 1, 1),
                  maximumDate: DateTime.now(),
                  onDateTimeChanged: (DateTime newDate) {
                    selectedDate = newDate;
                  },
                ),
              ),
            ],
            cancelButton: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CupertinoActionSheetAction(
                  onPressed: () {
                    Navigator.pop(context, selectedDate);
                  },
                  isDefaultAction: true,
                  child: Text(
                    'Confirm',
                    style: textStyles.bodyMedium?.copyWith(
                      color: colorStyle.textPositive,
                    ),
                  ),
                ),
                Divider(height: 0.5, color: colorStyle.primaryDisabled),
                CupertinoActionSheetAction(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  isDestructiveAction: true,
                  child: Text(
                    'Cancel',
                    style: textStyles.bodyMedium?.copyWith(
                      color: colorStyle.textNegative,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
