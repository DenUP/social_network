import 'package:flutter/material.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';

class PostImage extends StatelessWidget {
  final String imageUrl;
  const PostImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final colorStyle = Theme.of(context).appColors;
    final lightTheme = Theme.of(context).brightness == Brightness.light;

    Color colorForContainer = lightTheme
        ? colorStyle.primaryInitial
        : colorStyle.iconAccent;

    return Container(
      width: MediaQuery.of(context).size.width,
      height: 226,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(17)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(17),
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return const Center(child: CircularProgressIndicator());
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: MediaQuery.of(context).size.width,
              height: 226,
              decoration: BoxDecoration(
                color: colorForContainer,
                borderRadius: BorderRadius.circular(17),
              ),
            );
          },
        ),
      ),
    );
  }
}
