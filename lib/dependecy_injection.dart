import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:graphql/client.dart';
import 'package:share_your_tales/core/graphql/graphql_client.dart';
import 'package:share_your_tales/features/auth/data/mapper/user_mapper.dart';
import 'package:share_your_tales/features/auth/data/repository/auth_local_data_source_impl.dart';
import 'package:share_your_tales/features/auth/data/repository/auth_remote_data_source_impl.dart';
import 'package:share_your_tales/features/auth/data/repository/auth_repository_impl.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_local_data_source.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_remote_data_source.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_repository.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  getIt.registerLazySingleton(() => FlutterSecureStorage());
  // Local Data Source
  getIt.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(secureStorage: getIt()),
  );
  final token = await getIt<AuthLocalDataSource>().getToken();
  // Plugin

  getIt.registerLazySingleton<GraphQLClient>(
    () => createGraphClient(token: token),
  );
  getIt.registerLazySingleton(() => UserMapper());

  //repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: getIt(),
      localDataSource: getIt(),
      userMapper: getIt(),
    ),
  );

  // DataSource
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: getIt()),
  );
}
