import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/dependecy_injection.dart';
import 'package:share_your_tales/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:share_your_tales/features/profile/presentation/pages/profile_screen_view.dart';

@RoutePage()
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProfileBloc(profileRepository: getIt())..add(ProfileGetUserEvent()),

      child: ProfileScreenView(),
    );
  }
}
