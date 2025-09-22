import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
import 'package:share_your_tales/features/post/domain/repository/post_repository.dart';

part 'detail_post_event.dart';
part 'detail_post_state.dart';

class DetailPostBloc extends Bloc<DetailPostEvent, DetailPostState> {
  final PostRepository postRepository;
  DetailPostBloc({required this.postRepository}) : super(DetailPostInitial()) {
    on<PostLoadedEvent>(_onLoadedPostEvent);
    on<PostDetailLikeEvent>(_onLikePostEvent);
    on<PostDetailUnLikeEvent>(_onUnlikePostEvent);
  }

  Future<void> _onLoadedPostEvent(
    PostLoadedEvent event,
    Emitter<DetailPostState> emit,
  ) async {
    try {
      emit(DetailPostLoading());

      final post = await postRepository.getPost(event.id);
      emit(DetailPostSuccess(post: post));
    } catch (e) {
      emit(DetailPostError(message: e.toString()));
    }
  }

  Future<void> _onLikePostEvent(
    PostDetailLikeEvent event,
    Emitter<DetailPostState> emit,
  ) async {
    _updatePostLikeInUi(event.id, emit);
    try {
      await postRepository.likePost(event.id);
    } catch (e) {
      emit(DetailPostError(message: e.toString()));
    }
  }

  Future<void> _onUnlikePostEvent(
    PostDetailUnLikeEvent event,
    Emitter<DetailPostState> emit,
  ) async {
    _updatePostLikeInUi(event.id, emit);
    try {
      await postRepository.unlikePost(event.id);
    } catch (e) {
      emit(DetailPostError(message: e.toString()));
    }
  }

  void _updatePostLikeInUi(String postId, Emitter<DetailPostState> emit) {
    if (state is DetailPostSuccess) {
      final currentState = state as DetailPostSuccess;
      final post = currentState.post;

      if (post.id == postId) {
        final updatedPost = post.copyWith(
          isLiked: !post.isLiked,
          likesCount: post.isLiked ? post.likesCount - 1 : post.likesCount + 1,
        );

        emit(DetailPostSuccess(post: updatedPost));
      }
    }
  }
}
