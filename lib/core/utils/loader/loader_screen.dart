import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:share_your_tales/core/routing/route_constant.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_repository.dart';

class LoaderScreen extends StatefulWidget {
  final AuthRepository authRepository;
  const LoaderScreen({super.key, required this.authRepository});

  @override
  State<LoaderScreen> createState() => _LoaderScreenState();
}

class _LoaderScreenState extends State<LoaderScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    final token = await widget.authRepository.getToken();
    final user = await widget.authRepository.getUser();
    final isLoggedIn = token != null && user != null;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      if (isLoggedIn) {
        context.goNamed(RouteConstans.main, extra: user);
      } else {
        context.goNamed(RouteConstans.onboarding);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
