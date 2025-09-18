import 'package:go_router/go_router.dart';
import 'package:share_your_tales/core/routing/route_constant.dart';
import 'package:share_your_tales/core/utils/loader/loader_screen.dart';
import 'package:share_your_tales/dependecy_injection.dart';
import 'package:share_your_tales/features/auth/domain/entity/user.dart';
import 'package:share_your_tales/features/auth/presentation/pages/login_screen.dart';
import 'package:share_your_tales/features/auth/presentation/pages/register_screen.dart';
import 'package:share_your_tales/features/auth/presentation/pages/register_success.dart';
import 'package:share_your_tales/features/post/presentation/pages/favorites_post_screen.dart';
import 'package:share_your_tales/features/post/presentation/pages/main_screen.dart';
import 'package:share_your_tales/features/post/presentation/pages/my_posts_screen.dart';
import 'package:share_your_tales/features/profile/presentation/pages/profile_screen.dart';
import 'package:share_your_tales/features/splash/pages/onboarding_screen.dart';
import 'package:share_your_tales/features/splash/pages/splash_screen.dart';

final class AppRouting {
  static GoRouter get goRouter => GoRouter(
    initialLocation: '/loader',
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
      GoRoute(
        name: RouteConstans.registersuccess,
        path: '/registersuccess',
        builder: (context, state) {
          return RegisterSuccess();
        },
      ),
      GoRoute(
        name: RouteConstans.main,
        path: '/main',
        builder: (context, state) {
          final user = state.extra as User;

          return MainScreen(user: user);
        },
      ),
      GoRoute(
        name: RouteConstans.loader,
        path: '/loader',
        builder: (context, state) {
          return LoaderScreen(authRepository: getIt());
        },
      ),
      GoRoute(
        name: RouteConstans.profile,
        path: '/profile',
        builder: (context, state) {
          return ProfileScreen();
        },
      ),
      GoRoute(
        name: RouteConstans.favorite,
        path: '/favorite',
        builder: (context, state) {
          return FavoritesPostScreen();
        },
      ),
      GoRoute(
        name: RouteConstans.mypost,
        path: '/mypost',
        builder: (context, state) => MyPostsScreen(),
      ),
    ],
  );
}
