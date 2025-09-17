import 'package:share_your_tales/features/auth/data/mapper/user_mapper.dart';
import 'package:share_your_tales/features/post/data/graphql/fragments/post_fragments.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_favourite_posts_query.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_posts_query.graphql.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
import 'package:share_your_tales/features/post/domain/entity/post_page.dart';

class PostMapper {
  Post toEntity(Fragment$PostModel post) {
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

  PostsPage fromFavoritePosts(Query$GetFavouritePosts model) {
    final postsList = model.favouritePosts.data ?? [];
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
      afterCursor: model.favouritePosts.pageInfo?.afterCursor,
    );
  }
}
