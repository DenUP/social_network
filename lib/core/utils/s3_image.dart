import 'dart:io';

import 'package:dio/dio.dart';

class S3Image {
  final Dio dio;

  S3Image({required this.dio});

  Future<String> getSignedUrl({
    required String token,
    required String fileName,
    required String fileCategory,
  }) async {
    final response = await dio.get(
      '/v1/aws/signed-url',
      queryParameters: {'fileName': fileName, 'fileCategory': fileCategory},
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    return response.data;
  }

  Future<void> uploadFileToS3(String getImageUrl, File file) async {
    print("uploadFileToS3 - $getImageUrl");
    await dio.put(
      getImageUrl,
      data: file.openRead(),
      options: Options(headers: {'Content-Type': 'image/jpeg'}),
    );
  }

  Future<void> delImageUrl({
    required String token,
    required String fileName,
    required String fileCategory,
  }) async {
    await dio.delete(
      '/v1/aws/delete-s3-file',
      queryParameters: {'fileCategory': fileCategory, 'fileKey': fileName},
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }
}
