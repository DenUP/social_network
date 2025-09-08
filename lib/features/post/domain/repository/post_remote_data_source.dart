import 'package:share_your_tales/features/post/data/graphql/queries/get_post_query.graphql.dart';

abstract class PostRemoteDataSource {
  Future<Query$GetPost> getPost(String id);
}
