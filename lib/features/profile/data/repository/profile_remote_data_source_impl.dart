import 'dart:io';

import 'package:dio/dio.dart';
import 'package:graphql/client.dart';
import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/features/profile/data/graphql/mutations/user_edit_profile_mutation.graphql.dart';
import 'package:share_your_tales/features/profile/domain/repository/profile_remote_data_source.dart';

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final GraphQLClient client;
  final Dio dio;

  ProfileRemoteDataSourceImpl({required this.client, required this.dio});
  @override
  Future<Mutation$UserEditProfile$userEditProfile> userEditProfile({
    required String email,
    String? firstName,
    String? lastName,
    String? middleName,
    String? phone,
    String? avatarUrl,
    String? birthDate,
    String? country,
    Enum$GenderType? gender,
  }) async {
    final variable = Variables$Mutation$UserEditProfile(
      input: Input$EditProfileRequest(
        email: email,
        firstName: firstName,
        lastName: lastName,
        middleName: middleName,
        phone: phone,
        avatarUrl: avatarUrl,
        birthDate: birthDate,
        country: country,
        gender: gender,
      ),
    );
    final options = MutationOptions(
      document: documentNodeMutationUserEditProfile,
      variables: variable.toJson(),
      fetchPolicy: FetchPolicy.networkOnly,
    );
    final result = await client.mutate(options);

    if (result.hasException) {
      throw result.exception!;
    }
    final data = result.data;
    if (data == null) throw Exception('Data null');
    final response = Mutation$UserEditProfile.fromJson(data);

    final problem = response.userEditProfile.problem;
    if (problem != null) throw Exception(problem);
    final user = response.userEditProfile;
    return user;
  }

  @override
  Future<String> getImageUrl(String token, String fileName) async {
    final response = await dio.get(
      '/v1/aws/signed-url',
      queryParameters: {'fileName': fileName, 'fileCategory': 'AVATARS'},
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

  @override
  Future<void> delImageUrl(String token, String fileName) async {
    await dio.delete(
      '/v1/aws/delete-s3-file',
      queryParameters: {'fileCategory': 'AVATARS', 'fileKey': fileName},
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ),
    );
  }
}
