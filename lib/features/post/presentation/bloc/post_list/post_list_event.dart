part of 'post_list_bloc.dart';

sealed class PostListEvent extends Equatable {
  const PostListEvent();

  @override
  List<Object> get props => [];
}

final class PostListLoadedEvent extends PostListEvent {
  final Enum$PostFilterType type;
  final String? afterCursor;

  const PostListLoadedEvent({required this.type, required this.afterCursor});
  @override
  List<Object> get props => [type];
}

final class PostLoadedEvent extends PostListEvent {
  final String id;

  const PostLoadedEvent({required this.id});

  @override
  List<Object> get props => [id];
}

final class FavoriteListLoadedEvent extends PostListEvent {
  final String? afterCursor;

  const FavoriteListLoadedEvent({required this.afterCursor});

  @override
  List<Object> get props => [?afterCursor];
}

final class MyPostListEvenet extends PostListEvent {
  final String? afterCursor;

  const MyPostListEvenet({required this.afterCursor});

  @override
  List<Object> get props => [?afterCursor];
}

final class PostLikeEvent extends PostListEvent {
  final String id;

  const PostLikeEvent({required this.id});
  @override
  List<Object> get props => [id];
}

final class PostUnLikeEvent extends PostListEvent {
  final String id;

  const PostUnLikeEvent({required this.id});
  @override
  List<Object> get props => [id];
}

final class PostDeleteEvent extends PostListEvent {
  final String id;

  const PostDeleteEvent({required this.id});
  @override
  List<Object> get props => [id];
}
