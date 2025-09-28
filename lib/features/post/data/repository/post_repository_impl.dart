import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/core/widgets/s3_image.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_local_data_source.dart';
import 'package:share_your_tales/features/post/data/mapper/post_mapper.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
import 'package:share_your_tales/features/post/domain/entity/post_page.dart';
import 'package:share_your_tales/features/post/domain/repository/post_remote_data_source.dart';
import 'package:share_your_tales/features/post/domain/repository/post_repository.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource remoteDataSource;
  final PostMapper postMapper;
  final AuthLocalDataSource authLocalDataSource;
  final S3Image s3image;

  PostRepositoryImpl({
    required this.remoteDataSource,
    required this.postMapper,
    required this.authLocalDataSource,
    required this.s3image,
  });
  @override
  Future<Post> getPost(String id) async {
    final post = await remoteDataSource.getPost(id);
    return postMapper.toEntity(post.post);
  }

  @override
  Future<PostsPage> getPosts(
    Enum$PostFilterType type,
    String? afterCursor,
  ) async {
    final post = await remoteDataSource.getPosts(type, afterCursor);
    return postMapper.fromPosts(post);
  }

  @override
  Future<Post> likePost(String id) async {
    final post = await remoteDataSource.likePost(id);
    return postMapper.toEntity(post.postLike);
  }

  @override
  Future<Post> unlikePost(String id) async {
    final post = await remoteDataSource.unlikePost(id);
    return postMapper.toEntity(post.postUnlike);
  }

  @override
  Future<PostsPage> getFavouritePosts(String? afterCursor) async {
    final post = await remoteDataSource.getFavouritePosts(afterCursor);
    return postMapper.fromFavoritePosts(post);
  }

  @override
  Future<PostsPage> getMyPosts(String? afterCursor) async {
    final post = await remoteDataSource.getMyPosts(afterCursor);
    return postMapper.fromMyPosts(post);
  }

  @override
  Future<void> deletePost(String id) async {
    await remoteDataSource.deletePost(id);
  }
}
