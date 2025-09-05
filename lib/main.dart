import 'package:flutter/material.dart';
import 'package:share_your_tales/core/routing/app_routing.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/dependecy_injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Share you tales',
      theme: createLightTheme(),
      darkTheme: createDarkTheme(),
      themeMode: ThemeMode.system,
      routerConfig: AppRouting.goRouter,
    );
  }
}
