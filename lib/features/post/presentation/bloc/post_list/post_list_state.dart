part of 'post_list_bloc.dart';

sealed class PostListState extends Equatable {
  const PostListState();

  @override
  List<Object> get props => [];
}

final class PostListInitial extends PostListState {}

final class PostListLoading extends PostListState {}

final class PostListSuccess extends PostListState {
  final List<Post> posts;
  final String? afterCursor;
  final bool isLoadingMore;

  const PostListSuccess({
    required this.posts,
    required this.afterCursor,
    required this.isLoadingMore,
  });

  @override
  List<Object> get props => [posts, isLoadingMore];
}

final class DetailPostSuccess extends PostListState {
  final Post post;

  const DetailPostSuccess({required this.post});

  @override
  List<Object> get props => [post];
}

final class PostListError extends PostListState {
  final String message;

  const PostListError({required this.message});
  @override
  List<Object> get props => [message];
}
