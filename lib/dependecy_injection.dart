import 'package:get_it/get_it.dart';
import 'package:graphql/client.dart';
import 'package:share_your_tales/core/graphql/graphql_client.dart';
import 'package:share_your_tales/features/auth/data/repository/auth_remote_data_source_impl.dart';
import 'package:share_your_tales/features/auth/data/repository/auth_repository_impl.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_remote_data_source.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_repository.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  // Plugin
  getIt.registerLazySingleton<GraphQLClient>(
    () => createGraphClient(token: null),
  );

  //repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: getIt()),
  );

  // DataSource
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: getIt()),
  );
}
