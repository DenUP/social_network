import 'dart:io';

import 'package:share_your_tales/features/post/domain/entity/post.dart';

abstract class CreateRepository {
  Future<Post> createPost(String title, String description, String mediaUrl);

  Future<String> uploadPostsImg(File file);
  

}
