import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:share_your_tales/features/auth/presentation/pages/login_screen.dart';
import 'package:share_your_tales/features/auth/presentation/pages/login_screen_view.dart';
import 'package:share_your_tales/features/auth/presentation/pages/register_screen.dart';
import 'package:share_your_tales/features/auth/presentation/pages/register_screen_view.dart';
import 'package:share_your_tales/features/auth/presentation/pages/register_success_screen.dart';
import 'package:share_your_tales/features/create/presentation/pages/create_post_screen.dart';
import 'package:share_your_tales/features/create/presentation/pages/create_post_screen_view.dart';
import 'package:share_your_tales/features/post/domain/entity/post.dart';
import 'package:share_your_tales/features/post/presentation/pages/detail_post_screen.dart';
import 'package:share_your_tales/features/post/presentation/pages/favorites_post_screen.dart';
import 'package:share_your_tales/features/post/presentation/pages/home_screen.dart';
import 'package:share_your_tales/features/post/presentation/pages/main_screen.dart';
import 'package:share_your_tales/features/post/presentation/pages/main_screen_view.dart';
import 'package:share_your_tales/features/post/presentation/pages/my_posts_screen.dart';
import 'package:share_your_tales/features/profile/presentation/pages/profile_screen.dart';
import 'package:share_your_tales/features/splash/pages/onboarding_screen.dart';
import 'package:share_your_tales/features/splash/pages/splash_screen.dart';
import 'package:share_your_tales/core/widgets/loader/loader_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: '/splash', page: SplashRoute.page),
    AutoRoute(path: '/onboarding', page: OnboardingRoute.page),
    AutoRoute(path: '/login', page: LoginRoute.page),
    AutoRoute(path: '/register', page: RegisterRoute.page),
    AutoRoute(path: '/registersuccess', page: RegisterSuccessRoute.page),
    AutoRoute(path: '/', page: LoaderRoute.page, initial: true),
    AutoRoute(path: '/detailpost', page: DetailPostRoute.page),
    AutoRoute(path: '/profile', page: ProfileRoute.page),
    AutoRoute(path: '/create', page: CreatePostRoute.page),

    AutoRoute(
      path: '/main',
      page: MainRoute.page,
      children: [
        AutoRoute(path: 'favorite', page: FavoritesPostRoute.page),
        AutoRoute(path: 'mypost', page: MyPostsRoute.page),
        AutoRoute(path: 'home', page: HomeRoute.page),
      ],
    ),
  ];
}
