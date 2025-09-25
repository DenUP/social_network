import 'package:share_your_tales/features/create/data/graphql/mutations/post_create_mutations.graphql.dart';

abstract class CreateRemoteDataSource {
  Future<Mutation$PostCreate> createPost(
    String title,
    String description,
    String mediaUrl,
  );
}
