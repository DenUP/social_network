import 'package:share_your_tales/features/auth/domain/entity/user.dart';

class Post {
  final String id;
  final String title;
  final String description;
  final String mediaUrl;
  final bool isLiked;
  final double likesCount;
  final String authorId;
  final User author;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;

  Post({
    required this.id,
    required this.title,
    required this.description,
    required this.mediaUrl,
    required this.isLiked,
    required this.likesCount,
    required this.authorId,
    required this.author,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
}
