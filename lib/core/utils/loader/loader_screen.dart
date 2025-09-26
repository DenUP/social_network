import 'dart:io';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:share_your_tales/core/routing/app_router.dart';
import 'package:share_your_tales/dependecy_injection.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_repository.dart';

@RoutePage()
class LoaderScreen extends StatefulWidget {
  const LoaderScreen({super.key});

  @override
  State<LoaderScreen> createState() => _LoaderScreenState();
}

class _LoaderScreenState extends State<LoaderScreen> {
  late final AuthRepository authRepository;
  @override
  void initState() {
    super.initState();
    authRepository = getIt<AuthRepository>();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    final token = await authRepository.getToken();
    final user = await authRepository.getUser();
    final isLoggedIn = token != null && user != null;

    if (!mounted) return;
    if (isLoggedIn) {
      context.router.replace(MainRoute());
    } else {
      Platform.isAndroid
          ? context.router.replace(SplashRoute())
          : context.router.replace(OnboardingRoute());
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
