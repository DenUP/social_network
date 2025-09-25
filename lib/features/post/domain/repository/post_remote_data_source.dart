import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/mutations/post_delete_mutations.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/mutations/post_dislike_mutations.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/mutations/post_like_mutations.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_favourite_posts_query.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_my_posts_query.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_post_query.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_posts_query.graphql.dart';

abstract class PostRemoteDataSource {
  Future<Query$GetPost> getPost(String id);
  Future<Query$GetPosts> getPosts(
    Enum$PostFilterType type,
    String? afterCursor,
  );
  Future<Query$GetFavouritePosts> getFavouritePosts(String? afterCursor);
  Future<Query$GetMyPost> getMyPosts(String? afterCursor);
  Future<Mutation$PostLike> likePost(String id);
  Future<Mutation$PostUnlike> unlikePost(String id);
  Future<Mutation$PostDelete> deletePost(String id);
}
