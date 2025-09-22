import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
import 'package:share_your_tales/features/post/presentation/bloc/post_list/post_list_bloc.dart';
import 'package:share_your_tales/features/post/presentation/widget/post_image.dart';
import 'package:share_your_tales/features/post/presentation/widget/row_author.dart';

class PostCard extends StatelessWidget {
  final PostListState state;
  final Post post;
  final VoidCallback onLikePressed;
  final VoidCallback onTap;
  const PostCard({
    super.key,
    required this.state,
    required this.post,
    required this.onLikePressed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    final lightTheme = Theme.of(context).brightness == Brightness.light;

    // Date
    DateTime parsedDate = DateTime.parse(post.createdAt);
    String formattedDate = DateFormat('dd.MM.yyyy').format(parsedDate);
    // IMG
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 0,
        borderOnForeground: false,
        margin: EdgeInsets.all(0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(0),
        ),
        color: colorStyle.bgSeconday,
        child: state is PostListLoading
            ? Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            post.title,
                            overflow: TextOverflow.clip,
                            maxLines: 1,
                            style: textStyles.bodyMedium?.copyWith(
                              color: colorStyle.textPrimary,
                            ),
                          ),
                        ),
                        Text(
                          formattedDate,
                          style: textStyles.labelSmall?.copyWith(
                            color: colorStyle.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 13),

                    // Image
                    PostImage(imageUrl: post.mediaUrl),
                    SizedBox(height: 20),

                    // Строка автор
                    RowAuthor(
                      onLikePressed: onLikePressed,
                      isLiked: post.isLiked,
                      likesCount: post.likesCount,
                      postTitle: post.title,
                      avatarUrl: post.author.avatarUrl,
                      firstName: post.author.firstName,
                      lastName: post.author.lastName,
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
