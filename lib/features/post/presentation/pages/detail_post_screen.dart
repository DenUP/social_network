import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/dependecy_injection.dart';
import 'package:share_your_tales/features/post/presentation/bloc/detail_post/detail_post_bloc.dart';
import 'package:share_your_tales/features/post/presentation/pages/detail_post_screen_view.dart';

@RoutePage()
class DetailPostScreen extends StatelessWidget {
  final String id;
  const DetailPostScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          DetailPostBloc(postRepository: getIt())..add(PostLoadedEvent(id: id)),
      child: DetailPostScreenView(),
    );
  }
}
