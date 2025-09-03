import 'package:get_it/get_it.dart';
import 'package:graphql/client.dart';
import 'package:share_your_tales/core/graphql/graphql_client.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  // Plugin
  getIt.registerLazySingleton<GraphQLClient>(
    () => createGraphClient(token: null),
  );
}
