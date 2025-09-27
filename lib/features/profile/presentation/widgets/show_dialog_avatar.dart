import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:image_picker/image_picker.dart';

Future<String?> showDialogAvatar(
  BuildContext context, {
  String? avatarUrl,
  File? avatarFile,
}) async {
  final colorStyle = Theme.of(context).appColors;
  final textStyles = Theme.of(context).textTheme;
  final lightTheme = Theme.of(context).brightness == Brightness.light;
  final picker = ImagePicker();

  bool hasAvatar = avatarUrl != null || avatarFile != null;

  return showCupertinoModalPopup<String>(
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
              onPressed: () async {
                final pickedFile = await picker.pickImage(
                  source: ImageSource.camera,
                );

                if (pickedFile != null) {
                  if (!context.mounted) return;
                  final cropped = await _showCropDialog(
                    context,
                    pickedFile.path,
                  );
                  if (!context.mounted) return;
                  if (cropped != null) Navigator.pop(context, cropped);
                }
              },
              child: Text(
                'Take a photo',
                style: textStyles.bodyMedium?.copyWith(
                  color: colorStyle.textAccent,
                ),
              ),
            ),
            CupertinoActionSheetAction(
              onPressed: () async {
                final pickedFile = await picker.pickImage(
                  source: ImageSource.gallery,
                );
                if (pickedFile != null) {
                  if (!context.mounted) return;
                  final cropped = await _showCropDialog(
                    context,
                    pickedFile.path,
                  );
                  if (!context.mounted) return;
                  if (cropped != null) Navigator.pop(context, cropped);
                }
              },
              child: Text(
                'Choose from library',
                style: textStyles.bodyMedium?.copyWith(
                  color: colorStyle.textAccent,
                ),
              ),
            ),
            CupertinoActionSheetAction(
              onPressed: hasAvatar
                  ? () => Navigator.pop(context, 'Delete')
                  : () => Navigator.pop(context),
              child: Text(
                'Delete photo',
                style: textStyles.bodyMedium?.copyWith(
                  color: hasAvatar
                      ? colorStyle.textNegative
                      : colorStyle.textSecondary,
                ),
              ),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(context),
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

// Функция для отображения диалога с обрезкой
Future<String?> _showCropDialog(BuildContext context, String imagePath) async {
  try {
    // Показываем модальный экран с кроппером
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: imagePath,
      aspectRatio: CropAspectRatio(ratioX: 1, ratioY: 1), // Квадрат
      compressQuality: 80,
      maxWidth: 500,
      maxHeight: 500,
    );

    return croppedFile?.path;
  } catch (e) {
    debugPrint("Ошибка при обрезке: $e");
    return null;
  }
}
