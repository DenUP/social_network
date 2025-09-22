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
    on<PostLikeEvent>(_onLikePostEvent);
    on<PostUnLikeEvent>(_onUnlikePostEvent);
    on<FavoriteListLoadedEvent>(_onLoadedFavoriteEvent);
    on<MyPostListEvenet>(_onLoadedMyPostEvent);
    on<PostDeleteEvent>(_onDeletePostEvent);
    on<PostLoadedEvent>(_onLoadedPostEvent);
  }

  Future<void> _onLoadedPostEvent(
    PostLoadedEvent event,
    Emitter<PostListState> emit,
  ) async {
    try {
      emit(PostListLoading());

      final post = await postRepository.getPost(event.id);
      emit(DetailPostSuccess(post: post));
    } catch (e) {
      emit(PostListError(message: e.toString()));
    }
  }

  Future<void> _onDeletePostEvent(
    PostDeleteEvent event,
    Emitter<PostListState> emit,
  ) async {
    if (state is! PostListSuccess) return;
    final currentState = state as PostListSuccess;

    try {
      await postRepository.deletePost(event.id);
      add(MyPostListEvenet(afterCursor: currentState.afterCursor));
    } catch (e) {
      emit(PostListError(message: e.toString()));
    }
  }

  Future<void> _onLoadedMyPostEvent(
    MyPostListEvenet event,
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
      final post = await postRepository.getMyPosts(event.afterCursor);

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

  Future<void> _onLoadedFavoriteEvent(
    FavoriteListLoadedEvent event,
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
      final post = await postRepository.getFavouritePosts(event.afterCursor);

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

  Future<void> _onLikePostEvent(
    PostLikeEvent event,
    Emitter<PostListState> emit,
  ) async {
    await _updatePostLikeInUi(event.id, true, emit);

    try {
      await postRepository.likePost(event.id);
    } catch (e) {
      emit(PostListError(message: e.toString()));
      await _updatePostLikeInUi(event.id, false, emit);
    }
  }

  Future<void> _onUnlikePostEvent(
    PostUnLikeEvent event,
    Emitter<PostListState> emit,
  ) async {
    await _updatePostLikeInUi(event.id, false, emit);
    try {
      await postRepository.unlikePost(event.id);
    } catch (e) {
      emit(PostListError(message: e.toString()));
      await _updatePostLikeInUi(event.id, true, emit);
    }
  }

  Future<void> _updatePostLikeInUi(
    String postId,
    bool targetIsLiked,
    Emitter<PostListState> emit,
  ) async {
    if (state is PostListSuccess) {
      final currentState = state as PostListSuccess;
      final updatePost = currentState.posts.map((post) {
        if (post.id == postId) {
          if (post.isLiked == targetIsLiked) return post;

          return post.copyWith(
            isLiked: targetIsLiked,
            likesCount: targetIsLiked
                ? post.likesCount + 1
                : post.likesCount - 1,
          );
        }
        return post;
      }).toList();
      emit(
        PostListSuccess(
          posts: updatePost,
          afterCursor: currentState.afterCursor,
          isLoadingMore: currentState.isLoadingMore,
        ),
      );
    }
  }
}
