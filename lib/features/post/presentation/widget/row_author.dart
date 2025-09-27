import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_plus/share_plus.dart';
import 'package:share_your_tales/core/extensions/theme_extensions.dart';
import 'package:share_your_tales/core/utils/custom_avatar.dart';

class RowAuthor extends StatelessWidget {
  final VoidCallback onLikePressed;
  final bool isLiked;
  final double likesCount;
  final String postTitle;
  final String? avatarUrl;
  final String? firstName;
  final String? lastName;

  const RowAuthor({
    super.key,
    required this.onLikePressed,
    required this.isLiked,
    required this.likesCount,
    required this.postTitle,
    required this.avatarUrl,
    required this.firstName,
    required this.lastName,
  });

  @override
  Widget build(BuildContext context) {
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    return Row(
      children: [
        // Avatar
        CustomAvatar(avatarUrl: avatarUrl, radius: 13),

        SizedBox(width: 7),
        // AuthOR name
        Text(
          '${firstName ?? ''} ${lastName != null && lastName!.isNotEmpty ? lastName![0].toUpperCase() : ''}.',
          style: textStyles.labelSmall?.copyWith(
            color: colorStyle.textSecondary,
          ),
        ),
        Spacer(),
        // Like Button
        InkWell(
          onTap: onLikePressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SvgPicture.asset(
                'assets/icons/heart_off.svg',
                colorFilter: ColorFilter.mode(
                  isLiked ? colorStyle.iconAccent : colorStyle.iconSecondary,
                  BlendMode.srcATop,
                ),
              ),
              SizedBox(width: 5),
              Text(
                likesCount.toInt().toString(),
                style: textStyles.labelSmall?.copyWith(
                  color: colorStyle.textPrimary,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 16),
        // Share
        InkWell(
          onTap: () {
            SharePlus.instance.share(ShareParams(text: postTitle));
          },
          child: SvgPicture.asset(
            'assets/icons/share_off.svg',
            colorFilter: ColorFilter.mode(
              colorStyle.iconPrimary,
              BlendMode.srcATop,
            ),
          ),
        ),
      ],
    );
  }
}
