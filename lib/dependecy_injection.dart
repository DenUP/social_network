import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:graphql/client.dart';
import 'package:share_your_tales/core/graphql/graphql_client.dart';
import 'package:share_your_tales/core/widgets/s3_image.dart';
import 'package:share_your_tales/features/auth/data/mapper/user_mapper.dart';
import 'package:share_your_tales/features/auth/data/repository/auth_local_data_source_impl.dart';
import 'package:share_your_tales/features/auth/data/repository/auth_remote_data_source_impl.dart';
import 'package:share_your_tales/features/auth/data/repository/auth_repository_impl.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_local_data_source.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_remote_data_source.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_repository.dart';
import 'package:share_your_tales/features/create/data/repository/create_remote_data_source_impl.dart';
import 'package:share_your_tales/features/create/data/repository/create_repository_impl.dart';
import 'package:share_your_tales/features/create/domain/repository/create_remote_data_source.dart';
import 'package:share_your_tales/features/create/domain/repository/create_repository.dart';
import 'package:share_your_tales/features/post/data/mapper/post_mapper.dart';
import 'package:share_your_tales/features/post/data/repository/post_remote_data_source_impl.dart';
import 'package:share_your_tales/features/post/data/repository/post_repository_impl.dart';
import 'package:share_your_tales/features/post/domain/repository/post_remote_data_source.dart';
import 'package:share_your_tales/features/post/domain/repository/post_repository.dart';
import 'package:share_your_tales/features/profile/data/repository/profile_local_data_source_impl.dart';
import 'package:share_your_tales/features/profile/data/repository/profile_remote_data_source_impl.dart';
import 'package:share_your_tales/features/profile/data/repository/profile_repository_impl.dart';
import 'package:share_your_tales/features/profile/domain/repository/profile_local_data_source.dart';
import 'package:share_your_tales/features/profile/domain/repository/profile_remote_data_source.dart';
import 'package:share_your_tales/features/profile/domain/repository/profile_repository.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  getIt.registerLazySingleton(() => FlutterSecureStorage());
  getIt.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl: 'https://internship-social-media.purrweb.net',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
      ),
    ),
  );
  getIt.registerLazySingleton(() => S3Image(dio: getIt()));

  // Local Data Source
  getIt.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(secureStorage: getIt()),
  );
  // Plugin

  getIt.registerLazySingleton<GraphQLClient>(
    () => createGraphClient(storage: getIt()),
  );
  getIt.registerLazySingleton(() => UserMapper());
  getIt.registerLazySingleton(() => PostMapper());

  //repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: getIt(),
      localDataSource: getIt(),
      userMapper: getIt(),
    ),
  );
  getIt.registerLazySingleton<PostRepository>(
    () => PostRepositoryImpl(
      remoteDataSource: getIt(),
      postMapper: getIt(),
      authLocalDataSource: getIt(),
      s3image: getIt(),
    ),
  );
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      userMapper: getIt(),
      localDataSource: getIt(),
      remoteDataSource: getIt(),
      authLocalDataSource: getIt(),
      s3image: getIt(),
    ),
  );
  getIt.registerLazySingleton<CreateRepository>(
    () => CreateRepositoryImpl(
      authLocalDataSource: getIt(),
      createRemoteDataSource: getIt(),
      postMapper: getIt(),
      s3image: getIt(),
    ),
  );

  // DataSource
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: getIt()),
  );
  getIt.registerLazySingleton<PostRemoteDataSource>(
    () => PostRemoteDataSourceImpl(client: getIt(), secureStorage: getIt()),
  );
  getIt.registerLazySingleton<ProfileLocalDataSource>(
    () => ProfileLocalDataSourceImpl(secureStorage: getIt()),
  );
  getIt.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(client: getIt(), dio: getIt()),
  );
  getIt.registerLazySingleton<CreateRemoteDataSource>(
    () => CreateRemoteDataSourceImpl(
      client: getIt(),
      secureStorage: getIt(),
      dio: getIt(),
    ),
  );
}
