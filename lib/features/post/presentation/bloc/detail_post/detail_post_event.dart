part of 'detail_post_bloc.dart';

sealed class DetailPostEvent extends Equatable {
  const DetailPostEvent();

  @override
  List<Object> get props => [];
}

final class PostLikeEvent extends DetailPostEvent {
  final String id;

  const PostLikeEvent({required this.id});
  @override
  List<Object> get props => [id];
}

final class PostUnLikeEvent extends DetailPostEvent {
  final String id;

  const PostUnLikeEvent({required this.id});
  @override
  List<Object> get props => [id];
}

final class PostLoadedEvent extends DetailPostEvent {
  final String id;

  PostLoadedEvent({required this.id});

  @override
  List<Object> get props => [id];
}

final class PostDetailLikeEvent extends DetailPostEvent {
  final String id;

  const PostDetailLikeEvent({required this.id});
  @override
  List<Object> get props => [id];
}

final class PostDetailUnLikeEvent extends DetailPostEvent {
  final String id;

  const PostDetailUnLikeEvent({required this.id});
  @override
  List<Object> get props => [id];
}
