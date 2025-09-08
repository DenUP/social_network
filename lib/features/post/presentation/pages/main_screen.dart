import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_your_tales/core/utils/custom_bottom_navbar.dart';
import 'package:share_your_tales/features/auth/domain/entity/user.dart';
import 'package:share_your_tales/features/post/presentation/pages/home_screen.dart';

class MainScreen extends StatefulWidget {
  final User user;
  const MainScreen({super.key, required this.user});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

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
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'Hello ${widget.user.firstName}!',
          style: TextTheme.of(context).displayMedium,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              onPressed: () {},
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
                          return const Icon(Icons.person, size: 40);
                        },
                      ),
                    )
                  : const Icon(Icons.person, size: 40),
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
