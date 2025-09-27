import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:share_your_tales/core/extensions/theme_extensions.dart';
import 'package:share_your_tales/core/routing/app_router.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/core/theme/provider/theme_provider.dart';
import 'package:share_your_tales/dependecy_injection.dart';
import 'package:share_your_tales/features/auth/domain/entity/user.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_repository.dart';
import 'package:share_your_tales/features/profile/presentation/bloc/profile_bloc.dart';

class DrawerMenu extends StatefulWidget {
  final User user;
  final GlobalKey<ScaffoldState> scaffoldKey;
  const DrawerMenu({super.key, required this.user, required this.scaffoldKey});

  @override
  State<DrawerMenu> createState() => _DrawerMenuState();
}

class _DrawerMenuState extends State<DrawerMenu> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    final lightTheme = Theme.of(context).isLight;

    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return Drawer(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(32, 80, 32, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    widget.user.avatarUrl != null &&
                            widget.user.avatarUrl!.isNotEmpty
                        ? ClipOval(
                            child: Image.network(
                              widget.user.avatarUrl!,
                              width: 80,
                              height: 80,
                              cacheWidth:
                                  (80 * MediaQuery.of(context).devicePixelRatio)
                                      .round(),
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 80,
                                  height: 80,
                                  color: colorStyle.bgTertiary,
                                  alignment: Alignment.center,
                                  child: SvgPicture.asset(
                                    width: 75,
                                    height: 75,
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
                              width: 80,
                              height: 80,
                              color: colorStyle.bgTertiary,
                              alignment: Alignment.center,
                              child: SvgPicture.asset(
                                width: 75,
                                height: 75,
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
                    SizedBox(height: 12),
                    Text(
                      "${widget.user.firstName == '' ? 'First' : widget.user.firstName} ${widget.user.lastName == '' ? 'Last' : widget.user.lastName}",
                      style: textStyles.headlineSmall?.copyWith(
                        color: colorStyle.textPrimary,
                      ),
                    ),
                    SizedBox(height: 60),

                    InkWell(
                      onTap: () {
                        context.router.push(ProfileRoute());
                        widget.scaffoldKey.currentState?.closeDrawer();
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/user24x24.svg',
                            width: 24,
                            height: 24,
                            colorFilter: ColorFilter.mode(
                              colorStyle.textPrimary,
                              BlendMode.srcATop,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Profile',
                            style: textStyles.labelLarge?.copyWith(
                              color: colorStyle.textButtonInitial,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 32),
                    InkWell(
                      onTap: () async {
                        await getIt.get<AuthRepository>().signOut();
                        if (!mounted) return;
                        this.context.read<ProfileBloc>().add(
                          ProfileSignOutEvent(),
                        );
                        if (!mounted) return;
                        this.context.router.replace(LoaderRoute());
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/arrow-right-on-rectangle.svg',
                            width: 24,
                            height: 24,
                            colorFilter: ColorFilter.mode(
                              colorStyle.textPrimary,
                              BlendMode.srcATop,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Exit',
                            style: textStyles.labelLarge?.copyWith(
                              color: colorStyle.textButtonInitial,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () {
                    themeProvider.toggleTheme();
                    widget.scaffoldKey.currentState?.openEndDrawer();
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      SvgPicture.asset(
                        lightTheme
                            ? 'assets/icons/sun.svg'
                            : "assets/icons/moon.svg",
                        width: 24,
                        height: 24,
                        colorFilter: ColorFilter.mode(
                          colorStyle.textPrimary,
                          BlendMode.srcATop,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        lightTheme ? 'Light theme' : 'Night theme',
                        style: textStyles.labelLarge?.copyWith(
                          color: colorStyle.textButtonInitial,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
