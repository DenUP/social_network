import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/core/extensions/theme_extensions.dart';
import 'package:share_your_tales/core/routing/app_router.dart';
import 'package:share_your_tales/core/widgets/custom_rich_text.dart';
import 'package:share_your_tales/core/widgets/custom_button.dart';
import 'package:share_your_tales/core/widgets/custom_text_field.dart';
import 'package:share_your_tales/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:share_your_tales/features/auth/utils/auth_validators.dart';

@RoutePage()
class RegisterScreenView extends StatefulWidget {
  const RegisterScreenView({super.key});

  @override
  State<RegisterScreenView> createState() => _RegisterScreenViewState();
}

class _RegisterScreenViewState extends State<RegisterScreenView> {
  final _keyForm = GlobalKey<FormState>();
  bool isButtonEnabled = false;
  String? serverErrorMessage;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void initState() {
    _emailController.addListener(_validateForm);
    _passwordController.addListener(_validateForm);
    _confirmPasswordController.addListener(_validateForm);

    _emailController.addListener(() {
      if (serverErrorMessage != null) {
        setState(() => serverErrorMessage = null);
      }
    });
    _passwordController.addListener(() {
      if (serverErrorMessage != null) {
        setState(() => serverErrorMessage = null);
      }
    });
    _confirmPasswordController.addListener(() {
      if (serverErrorMessage != null) {
        setState(() => serverErrorMessage = null);
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _emailController.removeListener(_validateForm);
    _passwordController.removeListener(_validateForm);
    _confirmPasswordController.removeListener(_validateForm);
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _validateForm() {
    final isFilled =
        _emailController.text.isNotEmpty &&
        _passwordController.text.isNotEmpty &&
        _confirmPasswordController.text.isNotEmpty;

    if (isFilled != isButtonEnabled) {
      setState(() {
        isButtonEnabled = isFilled;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          setState(() {
            serverErrorMessage = 'Enter correct e-mail and password';
          });
          _keyForm.currentState?.validate();
        }
        if (state is AuthSuccess) {
          context.router.replace(RegisterSuccessRoute());
        }
      },
      builder: (context, state) {
        return Scaffold(
          resizeToAvoidBottomInset: true,
          body: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
            child: Column(
              children: [
                Expanded(
                  child: Form(
                    autovalidateMode: AutovalidateMode.onUnfocus,
                    key: _keyForm,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Join us',
                          style: Theme.of(context).textTheme.displaySmall
                              ?.copyWith(
                                color: Theme.of(context).appColors.textAccent,
                              ),
                        ),

                        Text(
                          'You will be able to fully communicate',
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(
                                color: Theme.of(context).appColors.textPrimary,
                              ),
                        ),
                        SizedBox(height: 40),
                        CustomTextField(
                          title: 'E-mail',
                          hintText: 'Enter your e-mail',
                          controller: _emailController,
                          validator: (value) {
                            if (serverErrorMessage != null) {
                              return serverErrorMessage;
                            }
                            return validatorEmail(value);
                          },
                        ),
                        SizedBox(height: 16),
                        CustomTextField(
                          title: 'Password',
                          hintText: 'Enter your password',
                          controller: _passwordController,
                          isObscureText: true,
                          validator: (value) {
                            if (serverErrorMessage != null) {
                              return serverErrorMessage;
                            }
                            return validatorPassword(value);
                          },
                        ),
                        SizedBox(height: 16),
                        CustomTextField(
                          title: 'Confirm password',
                          hintText: 'Confirm your password',
                          controller: _confirmPasswordController,
                          isObscureText: true,
                          validator: (value) {
                            if (serverErrorMessage != null) {
                              return serverErrorMessage;
                            }
                            final password = _passwordController.text;
                            return validatorConfPassword(
                              value: value,
                              password: password,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                Column(
                  children: [
                    CustomRichText(
                      text: 'Already have an account? ',
                      buttonText: 'Log in',
                      route: LoginRoute(),
                    ),
                    SizedBox(height: 20),
                    CustomButton(
                      isLoading: state is AuthLoading,
                      title: 'Continue',
                      onTap: isButtonEnabled
                          ? () async {
                              if (_keyForm.currentState!.validate()) {
                                context.read<AuthBloc>().add(
                                  SignUpEvent(
                                    email: _emailController.text.trim(),
                                    password: _passwordController.text.trim(),
                                    passwordConfirm: _confirmPasswordController
                                        .text
                                        .trim(),
                                  ),
                                );
                              }
                              setState(() {});
                            }
                          : null,
                    ),
                    SizedBox(height: 62),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
