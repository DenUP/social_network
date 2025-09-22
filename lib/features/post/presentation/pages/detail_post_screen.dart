import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
import 'package:share_your_tales/features/post/presentation/widget/post_image.dart';
import 'package:share_your_tales/features/post/presentation/widget/row_author.dart';

@RoutePage()
class DetailPostScreen extends StatefulWidget {
  final Post post;
  final void Function(Post updatedPost) onLikePressed;
  const DetailPostScreen({
    super.key,
    required this.post,
    required this.onLikePressed,
  });

  @override
  State<DetailPostScreen> createState() => _DetailPostScreenState();
}

class _DetailPostScreenState extends State<DetailPostScreen> {
  late Post _post;

  @override
  void initState() {
    _post = widget.post;
    super.initState();
  }

  void _handleLikePressed() {
    widget.onLikePressed(_post);
    setState(() {
      if (_post.isLiked) {
        _post = _post.copyWith(
          isLiked: false,
          likesCount: _post.likesCount - 1,
        );
      } else {
        _post = _post.copyWith(isLiked: true, likesCount: _post.likesCount + 1);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final lightTheme = Theme.of(context).brightness == Brightness.light;
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    // дата
    DateTime parsedDate = DateTime.parse(widget.post.updatedAt);
    String formattedDate = DateFormat('dd.MM.yyyy').format(parsedDate);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            AutoRouter.of(context).pop();
          },
          icon: SvgPicture.asset(
            'assets/icons/arrow-left.svg',
            colorFilter: ColorFilter.mode(
              colorStyle.iconPrimary,
              BlendMode.srcATop,
            ),
          ),
        ),
        centerTitle: true,
        title: Text(
          widget.post.title,
          style: textStyles.headlineLarge?.copyWith(
            color: colorStyle.textPrimary,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  formattedDate,
                  style: textStyles.labelSmall?.copyWith(
                    color: colorStyle.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            PostImage(imageUrl: widget.post.mediaUrl),
            const SizedBox(height: 20),
            Text(
              widget.post.description,
              style: textStyles.labelSmall?.copyWith(
                color: colorStyle.textPrimary,
              ),
            ),
            const SizedBox(height: 20),
            // строка автор
            RowAuthor(
              onLikePressed: _handleLikePressed,
              isLiked: _post.isLiked,
              likesCount: _post.likesCount,
              postTitle: _post.title,
              avatarUrl: _post.author.avatarUrl,
              firstName: _post.author.firstName,
              lastName: _post.author.lastName,
            ),
          ],
        ),
      ),
    );
  }
}
