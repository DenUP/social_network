import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/core/graphql/schema.graphql.dart';
import 'package:share_your_tales/dependecy_injection.dart';
import 'package:share_your_tales/features/auth/domain/entity/user.dart';
import 'package:share_your_tales/features/post/presentation/bloc/post_list/post_list_bloc.dart';
import 'package:share_your_tales/features/post/presentation/pages/main_screen_view.dart';

@RoutePage()
class MainScreen extends StatelessWidget {
  final User user;
  const MainScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostListBloc(postRepository: getIt())
        ..add(
          PostListLoadedEvent(type: Enum$PostFilterType.NEW, afterCursor: null),
        ),
      child: MainScreenView(user: user),
    );
  }
}
