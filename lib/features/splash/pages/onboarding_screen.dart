import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:share_your_tales/features/splash/widgets/onboarding_button.dart';
import 'package:share_your_tales/features/splash/widgets/onboarding_rich_text.dart';
@RoutePage()
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _fadeTransition;
  late final Animation<Offset> _slideTransition;

  @override
  void initState() {
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800),
    );

    _fadeTransition = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _slideTransition = Tween<Offset>(
      begin: Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _fadeTransition, curve: Curves.easeOut));

    Future.delayed(
      Duration(milliseconds: 300),
      () => _animationController.forward(),
    );
    super.initState();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Image.asset('assets/img/splash_img.jpg', fit: BoxFit.cover),
          ),

          // Logo
          Positioned(
            top: 95,
            left: 49,
            child: Column(children: [Image.asset('assets/img/share_logo.png')]),
          ),
          Positioned(
            top: 155,
            left: 24,
            child: Image.asset('assets/img/you_tale_logo.png'),
          ),

          // Анимированный текст и кнопка
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 50),
              child: SlideTransition(
                position: _slideTransition,
                child: FadeTransition(
                  opacity: _fadeTransition,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      OnboardingRichText(),
                      SizedBox(height: 20),
                      OnboardingButton(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
