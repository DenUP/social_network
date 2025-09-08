import 'package:flutter/material.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/features/post/presentation/widget/custom_switch.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
            child: CustomSwitch(
              onChanged: (index) {
                if (index == 0) {
                  print('context.read<MyBloc>().add(LoadNewEvent());');
                } else {
                  print('context.read<MyBloc>().add(LoadTopEvent());');
                }
              },
            ),
          ),
          Container(
            color: colorStyle.bgSeconday,
            width: MediaQuery.of(context).size.width,
            height: 370,
          ),
        ],
      ),
    );
  }
}
