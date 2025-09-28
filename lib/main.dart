import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:share_your_tales/core/routing/app_router.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/core/theme/provider/theme_provider.dart';
import 'package:share_your_tales/dependecy_injection.dart';
import 'package:share_your_tales/features/profile/domain/repository/profile_repository.dart';
import 'package:share_your_tales/features/profile/presentation/bloc/profile_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProfileBloc(profileRepository: getIt<ProfileRepository>())..add(ProfileGetUserEvent()),
      child: ChangeNotifierProvider(
        create: (context) => ThemeProvider(),
        child: Consumer<ThemeProvider>(
          builder: (context, themeProvider, child) {
            final appRouter = AppRouter();
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              title: 'Share you tales',
              theme: createLightTheme(),
              darkTheme: createDarkTheme(),
              themeMode: themeProvider.themeMode,
              routerConfig: appRouter.config(),
            );
          },
        ),
      ),
    );
  }
}
