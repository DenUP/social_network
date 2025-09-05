part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

final class SignInEvent extends AuthEvent {
  final String email;
  final String password;

  const SignInEvent({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

final class SignUpEvent extends AuthEvent {
  final String email;
  final String password;
  final String passwordConfirm;

  const SignUpEvent({
    required this.email,
    required this.password,
    required this.passwordConfirm,
  });
  @override
  List<Object> get props => [email, password, passwordConfirm];
}
