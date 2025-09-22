import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/core/routing/app_router.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
import 'package:share_your_tales/features/post/presentation/bloc/post_list/post_list_bloc.dart';
import 'package:share_your_tales/features/post/presentation/widget/custom_switch.dart';
import 'package:share_your_tales/features/post/presentation/widget/post_card.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
        Enum$PostFilterType type = Enum$PostFilterType.NEW;

        return Scaffold(
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
                child: CustomSwitch(
                  onChanged: (index) {
                    if (index == 0) {
                      type = Enum$PostFilterType.NEW;
                      context.read<PostListBloc>().add(
                        PostListLoadedEvent(type: type, afterCursor: null),
                      );
                    } else {
                      type = Enum$PostFilterType.TOP;
                      context.read<PostListBloc>().add(
                        PostListLoadedEvent(type: type, afterCursor: null),
                      );
                    }
                  },
                ),
              ),
              Expanded(
                child: state is PostListSuccess
                    ? ListView.builder(
                        itemCount:
                            state.posts.length + (!state.isLoadingMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == state.posts.length) {
                            if (state.afterCursor != null &&
                                !state.isLoadingMore) {
                              context.read<PostListBloc>().add(
                                PostListLoadedEvent(
                                  type: type,
                                  afterCursor: state.afterCursor,
                                ),
                              );
                            }
                            return Center(
                              child: Center(child: CircularProgressIndicator()),
                            );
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
                            onLikePressed: () => _onLikePressed(context, post),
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
            ],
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
