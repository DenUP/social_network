import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/core/routing/app_router.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/core/utils/custim_rich_text.dart';
import 'package:share_your_tales/core/utils/custom_button.dart';
import 'package:share_your_tales/core/utils/custom_text_field.dart';
import 'package:share_your_tales/dependecy_injection.dart';
import 'package:share_your_tales/features/auth/domain/repository/auth_repository.dart';
import 'package:share_your_tales/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:share_your_tales/features/auth/utils/auth_validators.dart';
import 'package:share_your_tales/features/profile/presentation/bloc/profile_bloc.dart';

@RoutePage()
class LoginScreenView extends StatefulWidget {
  const LoginScreenView({super.key});

  @override
  State<LoginScreenView> createState() => _LoginScreenViewState();
}

class _LoginScreenViewState extends State<LoginScreenView> {
  final _keyForm = GlobalKey<FormState>();
  bool isButtonEnabled = false;
  String? serverErrorMessage;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    _emailController.addListener(_validateForm);
    _passwordController.addListener(_validateForm);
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
    super.initState();
  }

  @override
  void dispose() {
    _emailController.removeListener(_validateForm);
    _passwordController.removeListener(_validateForm);
    super.dispose();
  }

  void _validateForm() {
    final isFilled =
        _emailController.text.isNotEmpty && _passwordController.text.isNotEmpty;

    if (isFilled != isButtonEnabled) {
      setState(() {
        isButtonEnabled = isFilled;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) async {
        if (state is AuthError) {
          setState(() {
            serverErrorMessage = state.message;
          });
          _keyForm.currentState?.validate();
        }
        if (state is AuthSuccess) {
          context.read<ProfileBloc>().add(ProfileSignInEvent());
          print('Начало');
          print('uSER');
          print(await getIt<AuthRepository>().getUser());
          print('Token');
          print(await getIt<AuthRepository>().getToken());
          print('конец');
          context.router.replace(MainRoute());
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Stack(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 16,
                  vertical: 44,
                ),
                child: Form(
                  autovalidateMode: AutovalidateMode.onUnfocus,
                  key: _keyForm,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Log in',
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
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 62,
                left: 16,
                right: 16,
                child: Column(
                  children: [
                    CustimRichText(
                      text: 'No account?',
                      buttonText: 'Register',
                      route: RegisterRoute(),
                    ),
                    SizedBox(height: 20),
                    CustomButton(
                      isLoading: state is AuthLoading,
                      title: 'Continue',
                      onTap: isButtonEnabled
                          ? () async {
                              if (_keyForm.currentState!.validate()) {
                                context.read<AuthBloc>().add(
                                  SignInEvent(
                                    email: _emailController.text.trim(),
                                    password: _passwordController.text.trim(),
                                  ),
                                );
                              }
                            }
                          : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
