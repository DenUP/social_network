// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [CreatePostScreen]
class CreatePostRoute extends PageRouteInfo<void> {
  const CreatePostRoute({List<PageRouteInfo>? children})
    : super(CreatePostRoute.name, initialChildren: children);

  static const String name = 'CreatePostRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CreatePostScreen();
    },
  );
}

/// generated route for
/// [CreatePostScreenView]
class CreatePostRouteView extends PageRouteInfo<void> {
  const CreatePostRouteView({List<PageRouteInfo>? children})
    : super(CreatePostRouteView.name, initialChildren: children);

  static const String name = 'CreatePostRouteView';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CreatePostScreenView();
    },
  );
}

/// generated route for
/// [DetailPostScreen]
class DetailPostRoute extends PageRouteInfo<DetailPostRouteArgs> {
  DetailPostRoute({
    Key? key,
    required Post post,
    required void Function(Post) onLikePressed,
    List<PageRouteInfo>? children,
  }) : super(
         DetailPostRoute.name,
         args: DetailPostRouteArgs(
           key: key,
           post: post,
           onLikePressed: onLikePressed,
         ),
         initialChildren: children,
       );

  static const String name = 'DetailPostRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DetailPostRouteArgs>();
      return DetailPostScreen(
        key: args.key,
        post: args.post,
        onLikePressed: args.onLikePressed,
      );
    },
  );
}

class DetailPostRouteArgs {
  const DetailPostRouteArgs({
    this.key,
    required this.post,
    required this.onLikePressed,
  });

  final Key? key;

  final Post post;

  final void Function(Post) onLikePressed;

  @override
  String toString() {
    return 'DetailPostRouteArgs{key: $key, post: $post, onLikePressed: $onLikePressed}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DetailPostRouteArgs) return false;
    return key == other.key && post == other.post;
  }

  @override
  int get hashCode => key.hashCode ^ post.hashCode;
}

/// generated route for
/// [FavoritesPostScreen]
class FavoritesPostRoute extends PageRouteInfo<void> {
  const FavoritesPostRoute({List<PageRouteInfo>? children})
    : super(FavoritesPostRoute.name, initialChildren: children);

  static const String name = 'FavoritesPostRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const FavoritesPostScreen();
    },
  );
}

/// generated route for
/// [HomeScreen]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeScreen();
    },
  );
}

/// generated route for
/// [LoaderScreen]
class LoaderRoute extends PageRouteInfo<void> {
  const LoaderRoute({List<PageRouteInfo>? children})
    : super(LoaderRoute.name, initialChildren: children);

  static const String name = 'LoaderRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoaderScreen();
    },
  );
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginScreen();
    },
  );
}

/// generated route for
/// [LoginScreenView]
class LoginRouteView extends PageRouteInfo<void> {
  const LoginRouteView({List<PageRouteInfo>? children})
    : super(LoginRouteView.name, initialChildren: children);

  static const String name = 'LoginRouteView';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginScreenView();
    },
  );
}

/// generated route for
/// [MainScreen]
class MainRoute extends PageRouteInfo<void> {
  const MainRoute({List<PageRouteInfo>? children})
    : super(MainRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MainScreen();
    },
  );
}

/// generated route for
/// [MainScreenView]
class MainRouteView extends PageRouteInfo<void> {
  const MainRouteView({List<PageRouteInfo>? children})
    : super(MainRouteView.name, initialChildren: children);

  static const String name = 'MainRouteView';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MainScreenView();
    },
  );
}

/// generated route for
/// [MyPostsScreen]
class MyPostsRoute extends PageRouteInfo<void> {
  const MyPostsRoute({List<PageRouteInfo>? children})
    : super(MyPostsRoute.name, initialChildren: children);

  static const String name = 'MyPostsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MyPostsScreen();
    },
  );
}

/// generated route for
/// [OnboardingScreen]
class OnboardingRoute extends PageRouteInfo<void> {
  const OnboardingRoute({List<PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OnboardingScreen();
    },
  );
}

/// generated route for
/// [ProfileScreen]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileScreen();
    },
  );
}

/// generated route for
/// [RegisterScreen]
class RegisterRoute extends PageRouteInfo<void> {
  const RegisterRoute({List<PageRouteInfo>? children})
    : super(RegisterRoute.name, initialChildren: children);

  static const String name = 'RegisterRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RegisterScreen();
    },
  );
}

/// generated route for
/// [RegisterScreenView]
class RegisterRouteView extends PageRouteInfo<void> {
  const RegisterRouteView({List<PageRouteInfo>? children})
    : super(RegisterRouteView.name, initialChildren: children);

  static const String name = 'RegisterRouteView';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RegisterScreenView();
    },
  );
}

/// generated route for
/// [RegisterSuccessScreen]
class RegisterSuccessRoute extends PageRouteInfo<void> {
  const RegisterSuccessRoute({List<PageRouteInfo>? children})
    : super(RegisterSuccessRoute.name, initialChildren: children);

  static const String name = 'RegisterSuccessRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RegisterSuccessScreen();
    },
  );
}

/// generated route for
/// [SplashScreen]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashScreen();
    },
  );
}
