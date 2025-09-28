import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/dependecy_injection.dart';
import 'package:share_your_tales/features/post/domain/repository/post_repository.dart';
import 'package:share_your_tales/features/post/presentation/bloc/post_list/post_list_bloc.dart';
import 'package:share_your_tales/features/post/presentation/pages/main_screen_view.dart';

@RoutePage()
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostListBloc(postRepository: getIt<PostRepository>())
        ..add(
          PostListLoadedEvent(type: Enum$PostFilterType.NEW, afterCursor: null),
        ),
      child: MainScreenView(),
    );
  }
}
