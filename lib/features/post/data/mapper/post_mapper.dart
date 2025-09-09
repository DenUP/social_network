import 'package:share_your_tales/features/auth/data/mapper/user_mapper.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_post_query.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_posts_query.graphql.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
import 'package:share_your_tales/features/post/domain/entity/post_page.dart';

class PostMapper {
  Post toEntity(Query$GetPost model) {
    final post = model.post;
    return Post(
      id: post.id,
      title: post.title,
      description: post.description,
      mediaUrl: post.mediaUrl,
      isLiked: post.isLiked,
      likesCount: post.likesCount,
      authorId: post.authorId,
      createdAt: post.createdAt,
      updatedAt: post.updatedAt,
      deletedAt: post.deletedAt,
      author: UserMapper().toUser(post.author),
    );
  }

  PostsPage fromPosts(Query$GetPosts model) {
    final postsList = model.posts.data ?? [];
    final posts = postsList
        .map(
          (post) => Post(
            id: post.id,
            title: post.title,
            description: post.description,
            mediaUrl: post.mediaUrl,
            isLiked: post.isLiked,
            likesCount: post.likesCount,
            authorId: post.authorId,
            createdAt: post.createdAt,
            updatedAt: post.updatedAt,
            deletedAt: post.deletedAt,
            author: UserMapper().toUser(post.author),
          ),
        )
        .toList();
    return PostsPage(
      posts: posts,
      afterCursor: model.posts.pageInfo?.afterCursor,
    );
  }
}
