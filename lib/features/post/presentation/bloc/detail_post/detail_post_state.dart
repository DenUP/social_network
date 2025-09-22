part of 'detail_post_bloc.dart';

sealed class DetailPostState extends Equatable {
  const DetailPostState();

  @override
  List<Object> get props => [];
}

final class DetailPostInitial extends DetailPostState {}

final class DetailPostSuccess extends DetailPostState {
  final Post post;

  DetailPostSuccess({required this.post});

  @override
  List<Object> get props => [post];
}

final class DetailPostLoading extends DetailPostState {}

final class DetailPostError extends DetailPostState {
  final String message;

  DetailPostError({required this.message});
  @override
  List<Object> get props => [message];
}
