import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
import 'package:share_your_tales/features/post/domain/entity/post_delete.dart';
import 'package:share_your_tales/features/post/domain/entity/post_page.dart';

abstract class PostRepository {
  Future<Post> getPost(String id);
  Future<PostsPage> getPosts(Enum$PostFilterType type, String? afterCursor);
  Future<PostsPage> getFavouritePosts(String? afterCursor);
  Future<PostsPage> getMyPosts(String? afterCursor);
  Future<Post> likePost(String id);
  Future<Post> unlikePost(String id);
  Future<void> deletePost(String id);
}
