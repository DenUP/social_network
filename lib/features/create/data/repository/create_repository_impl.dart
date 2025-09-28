import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:share_your_tales/core/widgets/s3_image.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_local_data_source.dart';
import 'package:share_your_tales/features/create/domain/repository/create_remote_data_source.dart';
import 'package:share_your_tales/features/create/domain/repository/create_repository.dart';
import 'package:share_your_tales/features/post/data/mapper/post_mapper.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
  
class CreateRepositoryImpl implements CreateRepository {
  final AuthLocalDataSource authLocalDataSource;
  final CreateRemoteDataSource createRemoteDataSource;
  final PostMapper postMapper;
  final S3Image s3image;

  CreateRepositoryImpl({
    required this.authLocalDataSource,
    required this.createRemoteDataSource,
    required this.postMapper,
    required this.s3image,
  });
  @override
  Future<Post> createPost(
    String title,
    String description,
    String mediaUrl,
  ) async {
    try {
      final res = await createRemoteDataSource.createPost(
        title,
        description,
        mediaUrl,
      );
      return postMapper.toEntity(res.postCreate);
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<String> uploadPostsImg(File file) async {
    final token = await authLocalDataSource.getToken();
    if (token == null) {
      throw Exception('Token is nullable');
    }
    final fileName = path.basename(file.path);
    final getImageUrl = await s3image.getSignedUrl(
      token: token,
      fileName: fileName,
      fileCategory: 'POSTS',
    );

    final uri = Uri.parse(getImageUrl);
    final fileUrl = uri.replace(query: '').toString();
    await s3image.uploadFileToS3(getImageUrl, file);
    return fileUrl;
  }
}
