import 'package:share_your_tales/features/auth/data/graphql/mutations/user_sign_in_mutation.graphql.dart';
import 'package:share_your_tales/features/auth/data/graphql/mutations/user_sign_up_mutation.graphql.dart';

abstract class AuthRemoteDataSource {
  Future<Mutation$UserSignIn$userSignIn> signIn(String email, String password);
  Future<Mutation$UserSignUp$userSignUp> signUp(
    String email,
    String password,
    String passwordConfirm,
  );
}
