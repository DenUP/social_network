import 'package:share_your_tales/features/post/domain/entity/post.dart';

class PostsPage {
  final List<Post> posts;
  final String? afterCursor;

  PostsPage({required this.posts, this.afterCursor});
}
