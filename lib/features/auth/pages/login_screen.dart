import 'package:flutter/material.dart';
import 'package:share_your_tales/core/theme/app_theme.dart';
import 'package:share_your_tales/core/utils/custim_rich_text.dart';
import 'package:share_your_tales/core/utils/custom_button.dart';
import 'package:share_your_tales/core/utils/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _keyForm = GlobalKey<FormState>();
  bool isButtonEnabled = false;

  String? validatorEmail;
  String? validatorPassword;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    _emailController.addListener(_validateForm);
    _passwordController.addListener(_validateForm);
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
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 44),
            child: Form(
              key: _keyForm,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Log in',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: Theme.of(context).appColors.textAccent,
                    ),
                  ),

                  Text(
                    'You will be able to fully communicate',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: Theme.of(context).appColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 40),
                  CustomTextField(
                    title: 'E-mail',
                    hintText: 'Enter your e-mail',
                    controller: _emailController,
                    validator: (_) => validatorEmail,
                  ),
                  SizedBox(height: 16),
                  CustomTextField(
                    title: 'Password',
                    hintText: 'Enter your password',
                    controller: _passwordController,
                    isObscureText: true,
                    validator: (_) => validatorPassword,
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
                CustimRichText(text: 'No account?', buttonText: 'Register'),
                SizedBox(height: 20),
                CustomButton(
                  title: 'Continue',
                  onTap: isButtonEnabled
                      ? () async {
                          validatorEmail;
                          validatorPassword;

                          setState(() {
                            validatorEmail = 'Enter correct email';
                            validatorPassword = 'Enter correct password';
                          });
                          _keyForm.currentState!.validate();
                        }
                      : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
