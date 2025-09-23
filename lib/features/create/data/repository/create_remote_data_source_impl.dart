import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:graphql/client.dart';
import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/features/create/data/graphql/mutations/post_create_mutations.graphql.dart';
import 'package:share_your_tales/features/create/domain/repository/create_remote_data_source.dart';

class CreateRemoteDataSourceImpl implements CreateRemoteDataSource {
  final GraphQLClient client;
  final FlutterSecureStorage secureStorage;
  final Dio dio;

  CreateRemoteDataSourceImpl({
    required this.client,
    required this.secureStorage,
    required this.dio,
  });
  @override
  Future<Mutation$PostCreate> createPost(
    String title,
    String description,
    String mediaUrl,
  ) async {
    final variable = Variables$Mutation$PostCreate(
      input: Input$CreatePostRequest(
        description: description,
        mediaUrl: mediaUrl,
        title: title,
      ),
    );
    final options = MutationOptions(
      document: documentNodeMutationPostCreate,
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
    return Mutation$PostCreate.fromJson(data);
  }

  @override
  Future<String> getImageUrl(String token, String fileName) async {
    final response = await dio.get(
      '/v1/aws/signed-url',
      queryParameters: {'fileName': fileName, 'fileCategory': 'POSTS'},
      options: Options(
        headers: {
          'accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ),
    );
    return response.data;
  }

  @override
  Future<void> uploadFileToS3(String getImageUrl, File file) async {
    print("uploadFileToS3 - $getImageUrl");
    await dio.put(
      getImageUrl,
      data: file.openRead(),
      options: Options(headers: {'Content-Type': 'image/jpeg'}),
    );
  }
}
