import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_post_query.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_posts_query.graphql.dart';

abstract class PostRemoteDataSource {
  Future<Query$GetPost> getPost(String id);
  Future<Query$GetPosts> getPosts(
    Enum$PostFilterType type,
    String? afterCursor,
  );
}
