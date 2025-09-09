abstract class Failure {
  final String message;

  Failure({required this.message});
}

class UnauthenticatedFailure extends Failure {
  UnauthenticatedFailure() : super(message: 'Не авторизован');
}
