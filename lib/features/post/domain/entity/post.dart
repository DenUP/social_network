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

  Post copyWith({
    String? id,
    String? title,
    String? description,
    String? mediaUrl,
    bool? isLiked,
    double? likesCount,
    String? authorId,
    String? createdAt,
    String? updatedAt,
    String? deletedAt,
    User? author,
  }) {
    return Post(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      mediaUrl: mediaUrl ?? this.mediaUrl,
      isLiked: isLiked ?? this.isLiked,
      likesCount: likesCount ?? this.likesCount,
      authorId: authorId ?? this.authorId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      author: author ?? this.author,
    );
  }
}
