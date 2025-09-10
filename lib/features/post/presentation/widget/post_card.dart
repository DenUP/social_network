import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
import 'package:share_your_tales/features/post/presentation/bloc/post_list_bloc.dart';

class PostCard extends StatelessWidget {
  final PostListState state;
  final Post post;
  final VoidCallback onLikePressed;
  const PostCard({
    super.key,
    required this.state,
    required this.post,
    required this.onLikePressed,
  });

  @override
  Widget build(BuildContext context) {
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    final lightTheme = Theme.of(context).brightness == Brightness.light;

    Color colorForContainer = lightTheme
        ? colorStyle.primaryInitial
        : colorStyle.iconAccent;

    // Date
    DateTime parsedDate = DateTime.parse(post.createdAt);
    String formattedDate = DateFormat('dd.MM.yyyy').format(parsedDate);
    // IMG
    return Card(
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
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 226,
                    decoration: BoxDecoration(
                      color: colorForContainer,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(17),
                      child: Image.network(
                        post.mediaUrl,
                        fit: BoxFit.cover,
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
                  ),
                  SizedBox(height: 20),
                  // Строка автор
                  Row(
                    children: [
                      // Avatar
                      ClipOval(
                        child:
                            post.author.avatarUrl != null &&
                                post.author.avatarUrl!.isNotEmpty
                            ? Image.network(
                                post.author.avatarUrl!,
                                width: 40,
                                height: 40,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 40,
                                    height: 40,
                                    color: colorStyle.bgTertiary,
                                    alignment: Alignment.center,
                                    child: SvgPicture.asset(
                                      width: 35,
                                      height: 35,
                                      'assets/icons/user.svg',
                                      colorFilter: ColorFilter.mode(
                                        lightTheme
                                            ? colorStyle.iconSecondary
                                            : colorStyle.iconPrimary,
                                        BlendMode.srcATop,
                                      ),
                                    ),
                                  );
                                },
                              )
                            : Container(
                                width: 40,
                                height: 40,
                                color: colorStyle.bgTertiary,
                                alignment: Alignment.center,
                                child: SvgPicture.asset(
                                  width: 35,
                                  height: 35,
                                  'assets/icons/user.svg',
                                  colorFilter: ColorFilter.mode(
                                    lightTheme
                                        ? colorStyle.iconSecondary
                                        : colorStyle.iconPrimary,
                                    BlendMode.srcATop,
                                  ),
                                ),
                              ),
                      ),

                      SizedBox(width: 7),
                      // AuthOR name
                      Text(
                        '${post.author.firstName ?? ''} ${post.author.lastName != null && post.author.lastName!.isNotEmpty ? post.author.lastName![0].toUpperCase() : ''}.',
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
                                post.isLiked
                                    ? colorStyle.iconAccent
                                    : colorStyle.iconSecondary,
                                BlendMode.srcATop,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              post.likesCount.toInt().toString(),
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
                          SharePlus.instance.share(
                            ShareParams(text: post.title),
                          );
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
                  ),
                ],
              ),
            ),
    );
  }
}
