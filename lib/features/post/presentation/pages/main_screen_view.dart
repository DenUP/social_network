import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/core/utils/custom_bottom_navbar.dart';
import 'package:share_your_tales/features/auth/domain/entity/user.dart';
import 'package:share_your_tales/features/post/presentation/pages/home_screen.dart';
import 'package:share_your_tales/features/post/presentation/widget/drawer_menu.dart';

class MainScreenView extends StatefulWidget {
  final User user;
  const MainScreenView({super.key, required this.user});

  @override
  State<MainScreenView> createState() => _MainScreenViewState();
}

class _MainScreenViewState extends State<MainScreenView> {
  int _selectedIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> _screens = [
    const HomeScreen(),
    const HomeScreen(),
    const HomeScreen(),
    // const FavoritesPage(),
    // const MyPostsPage(),
  ];

  void _onNavBarTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    final lightTheme = Theme.of(context).brightness == Brightness.light;

    return Scaffold(
      key: _scaffoldKey,
      drawer: DrawerMenu(user: widget.user, scaffoldKey: _scaffoldKey),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: Text(
          'Hello ${widget.user.firstName}!',
          style: textStyles.displayMedium,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              onPressed: () {
                _scaffoldKey.currentState?.openDrawer();
              },
              icon:
                  widget.user.avatarUrl != null &&
                      widget.user.avatarUrl!.isNotEmpty
                  ? ClipOval(
                      child: Image.network(
                        widget.user.avatarUrl!,
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 40,
                            height: 40,
                            color: colorStyle.bgTertiary,
                            alignment: Alignment.center,
                            child: SvgPicture.asset(
                              width: 35,
                              height: 35,
                              'assets/icons/user.svg',
                              colorFilter: ColorFilter.mode(
                                lightTheme
                                    ? colorStyle.iconSecondary
                                    : colorStyle.iconPrimary,
                                BlendMode.srcATop,
                              ),
                            ),
                          );
                        },
                      ),
                    )
                  : ClipOval(
                      child: Container(
                        width: 40,
                        height: 40,
                        color: colorStyle.bgTertiary,
                        alignment: Alignment.center,
                        child: SvgPicture.asset(
                          width: 35,
                          height: 35,
                          'assets/icons/user.svg',
                          colorFilter: ColorFilter.mode(
                            lightTheme
                                ? colorStyle.iconSecondary
                                : colorStyle.iconPrimary,
                            BlendMode.srcATop,
                          ),
                        ),
                      ),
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
    );
  }
}
