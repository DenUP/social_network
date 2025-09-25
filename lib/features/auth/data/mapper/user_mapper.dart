import 'package:share_your_tales/core/graphql/fragments/user_fragments.graphql.dart';
import 'package:share_your_tales/features/auth/domain/entity/user.dart';

class UserMapper {
  User toUser(Fragment$UserModel user) {
    return User(
      id: user.id,
      firstName: user.firstName ?? '',
      lastName: user.lastName ?? '',
      middleName: user.middleName ?? '',
      email: user.email,
      phone: user.phone ?? '',
      avatarUrl: user.avatarUrl ?? '',
      birthDate: user.birthDate ?? '',
      gender: user.gender ?? '',
      country: user.country ?? '',
      createdAt: user.createdAt,
      updatedAt: user.updatedAt,
      deletedAt: user.deletedAt ?? '',
    );
  }

  Fragment$UserModel toModel(User user) {
    return Fragment$UserModel(
      id: user.id,
      firstName: user.firstName ?? '',
      lastName: user.lastName ?? '',
      middleName: user.middleName ?? '',
      email: user.email,
      phone: user.phone ?? '',
      avatarUrl: user.avatarUrl ?? '',
      birthDate: user.birthDate ?? '',
      gender: user.gender ?? '',
      country: user.country ?? '',
      createdAt: user.createdAt ?? '',
      updatedAt: user.updatedAt ?? '',
      deletedAt: user.deletedAt ?? '',
    );
  }
}
