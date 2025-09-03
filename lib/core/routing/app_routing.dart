import 'package:go_router/go_router.dart';
import 'package:share_your_tales/core/routing/route_constant.dart';
import 'package:share_your_tales/features/auth/presentation/pages/login_screen.dart';
import 'package:share_your_tales/features/auth/presentation/pages/register_screen.dart';
import 'package:share_your_tales/features/splash/pages/onboarding_screen.dart';
import 'package:share_your_tales/features/splash/pages/splash_screen.dart';

final class AppRouting {
  static GoRouter get goRouter => GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        name: RouteConstans.splash,
        path: '/splash',
        builder: (context, state) => SplashScreen(),
      ),
      GoRoute(
        name: RouteConstans.onboarding,
        path: '/onboarding',
        builder: (context, state) => OnboardingScreen(),
      ),
      GoRoute(
        name: RouteConstans.login,
        path: '/login',
        builder: (context, state) {
          return LoginScreen();
        },
      ),
      GoRoute(
        name: RouteConstans.register,
        path: '/register',
        builder: (context, state) => RegisterScreen(),
      ),
    ],
  );
}
