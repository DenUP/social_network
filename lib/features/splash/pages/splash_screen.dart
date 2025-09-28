import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_your_tales/core/routing/app_router.dart';
import 'package:share_your_tales/features/splash/pages/onboarding_screen.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

final List<String> svgs = [
  'assets/icons/splash/vector_splash_one.svg',
  'assets/icons/splash/vector_splash_two.svg',
  'assets/icons/splash/vector_splash_three.svg',
  'assets/icons/splash/vector_splash_four.svg',
];

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  int index = 0;
  late final AnimationController _controller;
  @override
  void initState() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);

    // Переключение SVG - картинки
    Future.doWhile(() async {
      await Future.delayed(const Duration(milliseconds: 800));
      if (!mounted) return false;
      setState(() => index = (index + 1) % svgs.length);
      return true;
    });

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds: Platform.isAndroid ? 3 : 0), () {
        if (!mounted) return;
        Platform.isAndroid ? context.router.replace(OnboardingRoute()) : null;
      });
    });
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Platform.isAndroid
        ? Scaffold(
            body: Center(
              child: RotationTransition(
                turns: _controller,
                child: AnimatedSwitcher(
                  duration: Duration(milliseconds: 200),
                  transitionBuilder: (child, animation) =>
                      FadeTransition(opacity: animation, child: child),
                  child: SvgPicture.asset(svgs[index], key: ValueKey(index)),
                ),
              ),
            ),
          )
        : OnboardingScreen();
  }
}
