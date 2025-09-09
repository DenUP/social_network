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
