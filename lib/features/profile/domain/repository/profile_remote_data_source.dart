import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/features/profile/data/graphql/mutations/user_edit_profile_mutation.graphql.dart';

abstract class ProfileRemoteDataSource {
  Future<Mutation$UserEditProfile$userEditProfile> userEditProfile({
    required String email,
    String? firstName,
    String? lastName,
    String? middleName,
    String? phone,
    String? avatarUrl,
    String? birthDate,
    String? country,
    Enum$GenderType? gender,
  });
}
