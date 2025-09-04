import 'package:graphql/client.dart';
import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/features/auth/data/graphql/mutations/user_sign_in_mutation.graphql.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_remote_data_source.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final GraphQLClient client;

  AuthRemoteDataSourceImpl({required this.client});
  @override
  Future<Map<String, dynamic>> signIn(String email, String password) async {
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

    final data = result.data?['userSignIn'];
    if (data == null) throw Exception('Empty data');

    final problem = data['problem'];
    if (problem != null) throw Exception(problem['message']);

    final token = data['token'] as String?;
    final user = data['user'] as Map<String, dynamic>?;

    if (token == null) throw Exception('No token');

    return user!;
  }
}
