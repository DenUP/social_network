import 'package:graphql/client.dart';
import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_post_query.graphql.dart';
import 'package:share_your_tales/features/post/domain/repository/post_remote_data_source.dart';

class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  final GraphQLClient client;

  PostRemoteDataSourceImpl({required this.client});
  @override
  Future<Query$GetPost> getPost(String id) async {
    final variable = Variables$Query$GetPost(
      input: Input$PostIdRequest(id: id),
    );

    final options = QueryOptions(
      document: documentNodeQueryGetPost,
      variables: variable.toJson(),
      fetchPolicy: FetchPolicy.networkOnly,
    );

    final result = await client.query(options);

    if (result.hasException) {
      throw result.exception!;
    }

    final data = result.data;
    if (data == null) throw Exception('Empty data');

    final response = Query$GetPost.fromJson(data);
    return response;
  }
}
