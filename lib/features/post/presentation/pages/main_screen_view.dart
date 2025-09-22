import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/core/utils/custom_avatar.dart';
import 'package:share_your_tales/core/utils/custom_bottom_navbar.dart';
import 'package:share_your_tales/features/post/presentation/bloc/post_list/post_list_bloc.dart';
import 'package:share_your_tales/features/post/presentation/pages/favorites_post_screen.dart';
import 'package:share_your_tales/features/post/presentation/pages/home_screen.dart';
import 'package:share_your_tales/features/post/presentation/pages/my_posts_screen.dart';
import 'package:share_your_tales/features/post/presentation/widget/drawer_menu.dart';
import 'package:share_your_tales/features/profile/presentation/bloc/profile_bloc.dart';

@RoutePage()
class MainScreenView extends StatefulWidget {
  const MainScreenView({super.key,});

  @override
  State<MainScreenView> createState() => _MainScreenViewState();
}

class _MainScreenViewState extends State<MainScreenView> {
  int _selectedIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> _screens = [
    const HomeScreen(),
    const FavoritesPostScreen(),
    const MyPostsScreen(),
  ];

  void _onNavBarTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 0) {
      context.read<PostListBloc>().add(
        PostListLoadedEvent(type: Enum$PostFilterType.NEW, afterCursor: null),
      );
    }
    if (index == 1) {
      context.read<PostListBloc>().add(
        FavoriteListLoadedEvent(afterCursor: null),
      );
    }
    if (index == 2) {
      context.read<PostListBloc>().add(MyPostListEvenet(afterCursor: null));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    final lightTheme = Theme.of(context).brightness == Brightness.light;

    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return state is ProfileSuccess
            ? Scaffold(
                key: _scaffoldKey,
                drawer: DrawerMenu(user: state.user, scaffoldKey: _scaffoldKey),
                appBar: AppBar(
                  automaticallyImplyLeading: false,
                  centerTitle: false,
                  title: Text(
                    _selectedIndex == 0
                        ? 'Hello ${state.user.firstName}!'
                        : _selectedIndex == 1
                        ? 'Favorites'
                        : 'My posts',
                    style: textStyles.displayMedium,
                  ),
                  actions: [
                    Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: IconButton(
                        onPressed: () {
                          _scaffoldKey.currentState?.openDrawer();
                        },
                        icon: CustomAvatar(
                          avatarUrl: state.user.avatarUrl,
                          radius: 32,
                        ),
                      ),
                    ),
                  ],
                ),
                body: _screens[_selectedIndex],

                bottomNavigationBar: CustomBottomNavbar(
                  currentIndex: _selectedIndex,
                  onTap: _onNavBarTap,
                ),
              )
            : SizedBox();
      },
    );
  }
}
