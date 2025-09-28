import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/core/extensions/context_extensions.dart';
import 'package:share_your_tales/core/routing/app_router.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
import 'package:share_your_tales/features/post/presentation/bloc/post_list/post_list_bloc.dart';
import 'package:share_your_tales/features/post/presentation/widget/post_card.dart';

@RoutePage()
class FavoritesPostScreen extends StatelessWidget {
  const FavoritesPostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorStyle = context.appColors;
    final lightTheme = context.isLight;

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
                                "You haven't added anything\nto your favorites yet",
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
                                  FavoriteListLoadedEvent(
                                    afterCursor: state.afterCursor,
                                  ),
                                );
                              }
                            }

                            final post = state.posts[index];

                            return PostCard(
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
        );
      },
    );
  }

  void _onLikePressed(BuildContext context, Post post) async {
    if (!post.isLiked) {
      context.read<PostListBloc>().add(PostLikeEvent(id: post.id));
    } else {
      context.read<PostListBloc>().add(PostUnLikeEvent(id: post.id));
      await Future.delayed(Duration(milliseconds: 300));
      if (!context.mounted) return;
      context.read<PostListBloc>().add(
        FavoriteListLoadedEvent(afterCursor: null),
      );
    }
  }
}
