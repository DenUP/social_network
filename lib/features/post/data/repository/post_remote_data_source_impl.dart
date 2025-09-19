import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:graphql/client.dart';
import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/mutations/post_delete_mutations.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/mutations/post_dislike_mutations.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/mutations/post_like_mutations.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_favourite_posts_query.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_my_posts_query.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_post_query.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_posts_query.graphql.dart';
import 'package:share_your_tales/features/post/domain/repository/post_remote_data_source.dart';

class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  final GraphQLClient client;
  final FlutterSecureStorage secureStorage;

  PostRemoteDataSourceImpl({required this.client, required this.secureStorage});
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

  @override
  Future<Query$GetPosts> getPosts(
    Enum$PostFilterType type,
    String? afterCursor,
  ) async {
    final variable = Variables$Query$GetPosts(
      input: Input$FindPostsRequest(
        limit: 10,
        type: type,
        afterCursor: afterCursor,
      ),
    );

    final options = QueryOptions(
      document: documentNodeQueryGetPosts,
      variables: variable.toJson(),
      fetchPolicy: FetchPolicy.networkOnly,
    );
    final result = await client.query(options);

    if (result.hasException) {
      final unauthenticated = result.exception!.graphqlErrors.any(
        (e) => e.extensions?['code'] == 'UNAUTHENTICATED',
      );
      if (unauthenticated) {
        secureStorage.deleteAll();
        throw result.exception!;
      }

      throw result.exception!;
    }

    final data = result.data;
    if (data == null) throw Exception('Empty data');

    final response = Query$GetPosts.fromJson(data);
    return response;
  }

  @override
  Future<Mutation$PostLike> likePost(String id) async {
    final variable = Variables$Mutation$PostLike(
      input: Input$PostIdRequest(id: id),
    );

    final options = MutationOptions(
      document: documentNodeMutationPostLike,
      variables: variable.toJson(),
      fetchPolicy: FetchPolicy.networkOnly,
    );

    final result = await client.mutate(options);

    if (result.hasException) {
      final unauthenticated = result.exception!.graphqlErrors.any(
        (e) => e.extensions?['code'] == 'UNAUTHENTICATED',
      );
      if (unauthenticated) {
        secureStorage.deleteAll();
      }
    }
    final data = result.data;
    if (data == null) {
      throw Exception('Data == null');
    }
    return Mutation$PostLike.fromJson(data);
  }

  @override
  Future<Mutation$PostUnlike> unlikePost(String id) async {
    final variable = Variables$Mutation$PostUnlike(
      input: Input$PostIdRequest(id: id),
    );

    final options = MutationOptions(
      document: documentNodeMutationPostUnlike,
      variables: variable.toJson(),
      fetchPolicy: FetchPolicy.networkOnly,
    );

    final result = await client.mutate(options);

    if (result.hasException) {
      final unauthenticated = result.exception!.graphqlErrors.any(
        (e) => e.extensions?['code'] == 'UNAUTHENTICATED',
      );
      if (unauthenticated) {
        secureStorage.deleteAll();
      }

      throw result.exception!;
    }
    final data = result.data;
    if (data == null) {
      throw Exception('Data == null');
    }

    return Mutation$PostUnlike.fromJson(data);
  }

  @override
  Future<Query$GetFavouritePosts> getFavouritePosts(String? afterCursor) async {
    final variable = Variables$Query$GetFavouritePosts(
      input: Input$FindFavouritePostsRequest(
        limit: 10,
        afterCursor: afterCursor,
      ),
    );

    final options = QueryOptions(
      document: documentNodeQueryGetFavouritePosts,
      variables: variable.toJson(),
      fetchPolicy: FetchPolicy.networkOnly,
    );
    final result = await client.query(options);

    final data = result.data;
    if (data == null) throw Exception('Empty data');

    final response = Query$GetFavouritePosts.fromJson(data);
    return response;
  }

  @override
  Future<Query$GetMyPost> getMyPosts(String? afterCursor) async {
    final variable = Variables$Query$GetMyPost(
      input: Input$FindMyPostsRequest(afterCursor: afterCursor, limit: 10),
    );
    final options = QueryOptions(
      document: documentNodeQueryGetMyPost,
      variables: variable.toJson(),
      fetchPolicy: FetchPolicy.networkOnly,
    );

    final result = await client.query(options);
    final data = result.data;
    if (data == null) throw Exception('Empty data');

    final response = Query$GetMyPost.fromJson(data);
    return response;
  }

  @override
  Future<Mutation$PostDelete> deletePost(String id) async {
    final variable = Variables$Mutation$PostDelete(
      input: Input$PostIdRequest(id: id),
    );

    final options = MutationOptions(
      document: documentNodeMutationPostDelete,
      variables: variable.toJson(),
      fetchPolicy: FetchPolicy.networkOnly,
    );

    final result = await client.mutate(options);

    if (result.hasException) {
      final unauthenticated = result.exception!.graphqlErrors.any(
        (e) => e.extensions?['code'] == 'UNAUTHENTICATED',
      );
      if (unauthenticated) {
        secureStorage.deleteAll();
      }

      throw result.exception!;
    }
    final data = result.data;
    if (data == null) {
      throw Exception('Data == null');
    }

    return Mutation$PostDelete.fromJson(data);
  }
}
