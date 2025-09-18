import 'package:share_your_tales/features/auth/data/mapper/user_mapper.dart';
import 'package:share_your_tales/features/post/data/graphql/fragments/post_fragments.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_favourite_posts_query.graphql.dart';
import 'package:share_your_tales/features/post/data/graphql/queries/get_my_posts_query.graphql.dart';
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

  PostsPage _toPostsPage(
    List<Fragment$PostModel>? postsList,
    String? afterCursor,
  ) {
    final posts = (postsList ?? []).map((post) => toEntity(post)).toList();

    return PostsPage(posts: posts, afterCursor: afterCursor);
  }

  PostsPage fromPosts(Query$GetPosts model) {
    return _toPostsPage(model.posts.data, model.posts.pageInfo?.afterCursor);
  }

  PostsPage fromFavoritePosts(Query$GetFavouritePosts model) {
    return _toPostsPage(
      model.favouritePosts.data,
      model.favouritePosts.pageInfo?.afterCursor,
    );
  }

  PostsPage fromMyPosts(Query$GetMyPost model) {
    return _toPostsPage(
      model.myPosts.data,
      model.myPosts.pageInfo?.afterCursor,
    );
  }
}
