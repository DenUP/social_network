import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/features/create/domain/repository/create_repository.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';

part 'create_post_event.dart';
part 'create_post_state.dart';

class CreatePostBloc extends Bloc<CreatePostEvent, CreatePostState> {
  final CreateRepository createRepository;
  CreatePostBloc({required this.createRepository})
    : super(CreatePostInitial()) {
    on<CreatePostAddEvent>(_onCreatePost);
  }

  void _onCreatePost(
    CreatePostAddEvent event,
    Emitter<CreatePostState> emit,
  ) async {
    emit(CreatePostLoading());
    try {
      final urlLink = await createRepository.uploadPostsImg(event.mediaUrl);
      final post = await createRepository.createPost(
        event.title,
        event.description,
        urlLink,
      );
      emit(CreatePostSuccess(post: post));
    } catch (e) {
      emit(CreatePostError(message: e.toString()));
    }
  }
}
