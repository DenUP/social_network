import 'package:graphql/client.dart';
import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/features/auth/data/graphql/mutations/user_sign_in_mutation.graphql.dart';
import 'package:share_your_tales/features/auth/data/graphql/mutations/user_sign_up_mutation.graphql.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_remote_data_source.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final GraphQLClient client;

  AuthRemoteDataSourceImpl({required this.client});
  @override
  Future<Mutation$UserSignIn$userSignIn> signIn(
    String email,
    String password,
  ) async {
    final variables = Variables$Mutation$UserSignIn(
      input: Input$SignInRequest(email: email, password: password),
    );

    final options = MutationOptions(
      document: documentNodeMutationUserSignIn,
      variables: variables.toJson(),
      fetchPolicy: FetchPolicy.networkOnly,
    );

    final result = await client.mutate(options);

    if (result.hasException) {
      throw result.exception!;
    }
    final response = Mutation$UserSignIn.fromJson(result.data!);

    final problem = response.userSignIn.problem;
    if (problem != null) throw Exception(problem.message);
    final user = response.userSignIn;
    return user;
  }

  @override
  Future<Mutation$UserSignUp$userSignUp> signUp(
    String email,
    String password,
    String passwordConfirm,
  ) async {
    final variables = Variables$Mutation$UserSignUp(
      input: Input$SignUpRequest(
        email: email,
        password: password,
        passwordConfirm: passwordConfirm,
      ),
    );

    final options = MutationOptions(
      document: documentNodeMutationUserSignUp,
      variables: variables.toJson(),
      fetchPolicy: FetchPolicy.networkOnly,
    );

    final result = await client.mutate(options);

    if (result.hasException) {
      throw result.exception!;
    }
    final response = Mutation$UserSignUp.fromJson(result.data!);

    final problem = response.userSignUp.problem;
    if (problem != null) throw Exception(problem.message);
    final user = response.userSignUp;
    return user;
  }
}
