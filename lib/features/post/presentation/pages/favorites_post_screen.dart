import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/features/post/presentation/bloc/post_list_bloc.dart';
import 'package:share_your_tales/features/post/presentation/widget/post_card.dart';

class FavoritesPostScreen extends StatelessWidget {
  const FavoritesPostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    final lightTheme = Theme.of(context).brightness == Brightness.light;

    return BlocConsumer<PostListBloc, PostListState>(
      listener: (context, state) {
        // TODO: implement listener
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
                              // return Center(
                              //   child: Center(
                              //     child: CircularProgressIndicator(),
                              //   ),
                              // );
                            }

                            final post = state.posts[index];

                            return PostCard(
                              state: state,
                              post: post,
                              onLikePressed: () {
                                if (!post.isLiked) {
                                  context.read<PostListBloc>().add(
                                    PostLikeEvent(id: post.id),
                                  );
                                } else {
                                  context.read<PostListBloc>().add(
                                    PostUnLikeEvent(id: post.id),
                                  );
                                }
                              },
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
}
