import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_your_tales/core/routing/app_router.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
import 'package:share_your_tales/features/post/presentation/bloc/post_list/post_list_bloc.dart';
import 'package:share_your_tales/features/post/presentation/widget/post_card.dart';

@RoutePage()
class MyPostsScreen extends StatelessWidget {
  const MyPostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    final lightTheme = Theme.of(context).brightness == Brightness.light;

    return BlocConsumer<PostListBloc, PostListState>(
      listener: (context, state) {
        if (state is PostListError) {
          context.router.replace(LoaderRoute());
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(),
          body: Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: state is PostListSuccess
                // Empty
                ? state.posts.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                lightTheme
                                    ? 'assets/img/oopsLight.png'
                                    : 'assets/img/oopsDark.png',
                              ),
                              SizedBox(height: 24),
                              Text(
                                textAlign: TextAlign.center,
                                "You haven't posted any posts yet",
                              ),
                            ],
                          ),
                        )
                      // Not Empty
                      : ListView.builder(
                          itemCount: state.posts.length,
                          itemBuilder: (context, index) {
                            if (index == state.posts.length) {
                              if (state.afterCursor != null &&
                                  !state.isLoadingMore) {
                                context.read<PostListBloc>().add(
                                  MyPostListEvenet(
                                    afterCursor: state.afterCursor,
                                  ),
                                );
                              }
                            }

                            final post = state.posts[index];

                            return Dismissible(
                              key: ValueKey(post.id),
                              direction: DismissDirection.endToStart,
                              onDismissed: (direction) {
                                context.read<PostListBloc>().add(
                                  PostDeleteEvent(id: post.id),
                                );
                              },
                              background: Container(
                                alignment: Alignment.centerRight,
                                padding: EdgeInsets.only(right: 24),
                                color: colorStyle.negativeUniversal,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    SvgPicture.asset(
                                      'assets/icons/trash.svg',
                                      colorFilter: ColorFilter.mode(
                                        lightTheme
                                            ? colorStyle.textOnColor
                                            : colorStyle.textPrimary,
                                        BlendMode.srcATop,
                                      ),
                                      width: 32,
                                      height: 32,
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      'Delete',
                                      style: textStyles.bodySmall?.copyWith(
                                        color: lightTheme
                                            ? colorStyle.textOnColor
                                            : colorStyle.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              child: PostCard(
                                onTap: () {
                                  context.router.push(
                                    DetailPostRoute(
                                      post: post,
                                      onLikePressed: (updatedPost) =>
                                          _onLikePressed(context, updatedPost),
                                    ),
                                  );
                                },
                                state: state,
                                post: post,
                                onLikePressed: () =>
                                    _onLikePressed(context, post),
                              ),
                            );
                          },
                        )
                : state is PostListLoading
                ? Center(
                    child: CircularProgressIndicator(
                      color: colorStyle.primaryPressed,
                    ),
                  )
                : SizedBox(child: Text('Error $state')),
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: lightTheme
                ? colorStyle.primaryInitial
                : colorStyle.iconAccent,
            onPressed: () => context.router.push(CreatePostRoute()),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32),
            ),
            child: SvgPicture.asset(
              'assets/icons/plus-1.svg',
              colorFilter: ColorFilter.mode(
                colorStyle.iconContrast,
                BlendMode.srcATop,
              ),
            ),
          ),
        );
      },
    );
  }

  void _onLikePressed(BuildContext context, Post post) {
    if (!post.isLiked) {
      context.read<PostListBloc>().add(PostLikeEvent(id: post.id));
    } else {
      context.read<PostListBloc>().add(PostUnLikeEvent(id: post.id));
    }
  }
}
