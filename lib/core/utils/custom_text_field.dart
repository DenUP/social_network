import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_your_tales/core/extensions/theme_extensions.dart';

enum TextFieldState { initial, focused, error, success, disabled }

class CustomTextField extends StatefulWidget {
  final String title;
  final String hintText;
  final bool? isObscureText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final void Function(String)? onChanged;
  final bool isMultiline;

  const CustomTextField({
    super.key,
    required this.title,
    required this.hintText,
    required this.controller,
    this.isObscureText,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.isMultiline = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  final FocusNode focusNode = FocusNode();
  late bool _isObcureText;
  late TextFieldState _currentState;

  @override
  void initState() {
    _isObcureText = widget.isObscureText ?? false;
    _currentState = TextFieldState.initial;
    super.initState();

    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        setState(() {
          _currentState = TextFieldState.initial;
        });
      }
      if (!focusNode.hasFocus && widget.validator != null) {
        final result = widget.validator?.call(widget.controller.text);
        setState(() {
          _currentState = result == null
              ? TextFieldState.success
              : TextFieldState.error;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorStyle = Theme.of(context).appColors;
    final textStyles = Theme.of(context).textTheme;

    Color getInputColor() {
      switch (_currentState) {
        case TextFieldState.initial:
          return colorStyle.borderDisable;
        case TextFieldState.disabled:
          return colorStyle.borderDisable;
        case TextFieldState.focused:
          return colorStyle.borderAccent;
        case TextFieldState.error:
          return colorStyle.borderNegative;
        case TextFieldState.success:
          return colorStyle.borderPositive;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: textStyles.headlineMedium?.copyWith(
            color: colorStyle.textSecondary,
          ),
        ),
        TextFormField(
          keyboardType: widget.keyboardType,
          focusNode: focusNode,
          controller: widget.controller,
          obscureText: _isObcureText,
          maxLines: widget.isMultiline ? null : 1,
          style: textStyles.labelMedium?.copyWith(
            color: _currentState == TextFieldState.error
                ? colorStyle.textNegative
                : _currentState == TextFieldState.success
                ? colorStyle.textPositive
                : colorStyle.textPrimary,
          ),
          obscuringCharacter: '*',
          validator: (value) {
            _validate(value);
            return widget.validator?.call(value);
          },
          onChanged: (value) {
            widget.onChanged?.call(value);
          },
          decoration: InputDecoration(
            errorStyle: textStyles.labelSmall?.copyWith(
              color: colorStyle.textNegative,
            ),
            suffixIcon: widget.isObscureText == true
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        _isObcureText = !_isObcureText;
                      });
                    },
                    icon: SvgPicture.asset(
                      width: 20,
                      _isObcureText == true
                          ? 'assets/icons/eye_closed.svg'
                          : 'assets/icons/eye_open.svg',
                      colorFilter: ColorFilter.mode(
                        getInputColor(),
                        BlendMode.srcATop,
                      ),
                    ),
                  )
                : null,

            hintText: widget.hintText,
            hintStyle: textStyles.labelMedium?.copyWith(
              color: colorStyle.textSecondary,
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: getInputColor(), width: 1.5),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: getInputColor(), width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  void _validate(String? value) {
    final result = widget.validator?.call(value);
    setState(() {
      _currentState = result == null
          ? TextFieldState.success
          : TextFieldState.error;
    });
  }
}
