import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/dependecy_injection.dart';
import 'package:share_your_tales/features/create/domain/repository/create_repository.dart';
import 'package:share_your_tales/features/create/presentation/bloc/create_post_bloc.dart';
import 'package:share_your_tales/features/create/presentation/pages/create_post_screen_view.dart';

@RoutePage()
class CreatePostScreen extends StatelessWidget {
  const CreatePostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CreatePostBloc(createRepository: getIt<CreateRepository>()),
      child: CreatePostScreenView(),
    );
  }
}
