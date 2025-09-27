import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_your_tales/core/extensions/theme_extensions.dart';

class CustomBottomNavbar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    return BottomNavigationBar(
      selectedItemColor: colorStyle.textAccent,
      selectedLabelStyle: textStyles.titleLarge?.copyWith(
        color: colorStyle.textAccent,
      ),
      unselectedLabelStyle: textStyles.titleLarge?.copyWith(
        color: colorStyle.textTertiary,
      ),
      backgroundColor: colorStyle.bgPrimary,
      currentIndex: currentIndex,
      onTap: (index) {
        onTap(index);
      },
      type: BottomNavigationBarType.fixed,

      items: [
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            'assets/icons/home_off.svg',
            colorFilter: ColorFilter.mode(
              colorStyle.textTertiary,
              BlendMode.srcATop,
            ),
          ),
          activeIcon: SvgPicture.asset(
            'assets/icons/home_off.svg',
            colorFilter: ColorFilter.mode(
              colorStyle.textAccent,
              BlendMode.srcATop,
            ),
          ),
          label: 'Main',
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            'assets/icons/bookmark_off.svg',
            colorFilter: ColorFilter.mode(
              colorStyle.textTertiary,
              BlendMode.srcATop,
            ),
          ),
          activeIcon: SvgPicture.asset(
            'assets/icons/bookmark_off.svg',
            colorFilter: ColorFilter.mode(
              colorStyle.textAccent,
              BlendMode.srcATop,
            ),
          ),
          label: 'Favorites',
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            'assets/icons/photo_off.svg',
            colorFilter: ColorFilter.mode(
              colorStyle.textTertiary,
              BlendMode.srcATop,
            ),
          ),
          activeIcon: SvgPicture.asset(
            'assets/icons/photo_off.svg',
            colorFilter: ColorFilter.mode(
              colorStyle.textAccent,
              BlendMode.srcATop,
            ),
          ),
          label: 'My posts',
        ),
      ],
    );
  }
}
