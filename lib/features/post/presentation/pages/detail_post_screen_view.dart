import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/features/post/presentation/bloc/detail_post/detail_post_bloc.dart';
import 'package:share_your_tales/features/post/presentation/widget/post_image.dart';
import 'package:share_your_tales/features/post/presentation/widget/row_author.dart';

class DetailPostScreenView extends StatelessWidget {
  const DetailPostScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetailPostBloc, DetailPostState>(
      builder: (context, state) {
        final lightTheme = Theme.of(context).brightness == Brightness.light;
        final colorStyle = Theme.of(context).appColors;
        final textStyles = Theme.of(context).textTheme;

        if (state is DetailPostSuccess) {
          final post = state.post;

          // дата
          DateTime parsedDate = DateTime.parse(post.updatedAt);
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
                post.title,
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
                  PostImage(imageUrl: post.mediaUrl),
                  const SizedBox(height: 20),
                  Text(
                    post.description,
                    style: textStyles.labelSmall?.copyWith(
                      color: colorStyle.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // строка автор
                  RowAuthor(
                    onLikePressed: () {
                      if (!post.isLiked) {
                        context.read<DetailPostBloc>().add(
                          PostDetailLikeEvent(id: post.id),
                        );
                      } else {
                        context.read<DetailPostBloc>().add(
                          PostDetailUnLikeEvent(id: post.id),
                        );
                      }
                    },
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
          );
        } else {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
      },
    );
  }
}
