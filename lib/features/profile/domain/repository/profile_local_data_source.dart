import 'package:share_your_tales/core/graphql/fragments/user_fragments.graphql.dart';

abstract class ProfileLocalDataSource {
  Future<Fragment$UserModel?> getUser();
  Future<void> saveUser(Fragment$UserModel user);
  Future<void> delUser();
}
