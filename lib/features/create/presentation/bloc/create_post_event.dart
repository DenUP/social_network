part of 'create_post_bloc.dart';

sealed class CreatePostEvent extends Equatable {
  const CreatePostEvent();

  @override
  List<Object> get props => [];
}

final class CreatePostAddEvent extends CreatePostEvent {
  final String title;
  final String description;
  final File mediaUrl;

  const CreatePostAddEvent({
    required this.title,
    required this.description,
    required this.mediaUrl,
  });

  @override
  List<Object> get props => [title, description, mediaUrl];
}
