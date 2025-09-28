import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/dependecy_injection.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_repository.dart';
import 'package:share_your_tales/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:share_your_tales/features/auth/presentation/pages/register_screen_view.dart';

@RoutePage()
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(authRepository: getIt<AuthRepository>()),
      child: RegisterScreenView(),
    );
  }
}
