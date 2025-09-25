import 'package:flutter/material.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';

class CustomSwitch extends StatefulWidget {
  final Function(int index) onChanged;

  const CustomSwitch({super.key, required this.onChanged});

  @override
  _CustomSwitchState createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> {
  int _selectedIndex = 0;

  void _onTap(int index) {
    setState(() => _selectedIndex = index);
    widget.onChanged(index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(children: [_buildButton("New", 0), _buildButton("Top", 1)]),
    );
  }

  Widget _buildButton(String text, int index) {
    final lightTheme = Theme.of(context).brightness == Brightness.light;
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;
    final isSelected = _selectedIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => _onTap(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? lightTheme
                      ? colorStyle.primaryInitial
                      : colorStyle.iconAccent
                : colorStyle.bgSeconday,
            borderRadius: index == 0
                ? BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  )
                : BorderRadius.only(
                    topRight: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
          ),
          child: Center(
            child: Text(
              text,
              style: textStyles.labelLarge?.copyWith(
                color: isSelected
                    ? lightTheme
                          ? colorStyle.textOnColor
                          : colorStyle.bgPrimary
                    : colorStyle.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
