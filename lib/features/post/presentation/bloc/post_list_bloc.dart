import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
import 'package:share_your_tales/features/post/domain/repository/post_repository.dart';

part 'post_list_event.dart';
part 'post_list_state.dart';

class PostListBloc extends Bloc<PostListEvent, PostListState> {
  final PostRepository postRepository;
  bool _isLoadingMore = false;
  PostListBloc({required this.postRepository}) : super(PostListInitial()) {
    on<PostListEvent>((event, emit) {});
    on<PostListLoadedEvent>(_onLoadedEvent);
  }

  Future<void> _onLoadedEvent(
    PostListLoadedEvent event,
    Emitter<PostListState> emit,
  ) async {
    try {
      if (event.afterCursor == null) {
        emit(PostListLoading());
      } else {
        if (_isLoadingMore) return;
        _isLoadingMore = true;
      }
      if (state is PostListSuccess) {
        final post = state as PostListSuccess;
        emit(
          PostListSuccess(
            posts: post.posts,
            afterCursor: post.afterCursor,
            isLoadingMore: true,
          ),
        );
        await Future.delayed(Duration(milliseconds: 1500));
      }
      final post = await postRepository.getPosts(event.type, event.afterCursor);

      final allPost = (state is PostListSuccess && event.afterCursor != null)
          ? [...(state as PostListSuccess).posts, ...post.posts]
          : post.posts;

      emit(
        PostListSuccess(
          posts: allPost,
          afterCursor: post.afterCursor,
          isLoadingMore: false,
        ),
      );
    } catch (e) {
      emit(PostListError(message: e.toString()));
    } finally {
      _isLoadingMore = false;
    }
  }
}
