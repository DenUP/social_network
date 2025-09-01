String? validatorEmail(String? value, bool isEmailRegistered) {
  if (value == null || value.isEmpty) return 'Enter correct email';
  final pattern = r'^[^@]+@[^@]+\.[^@]+';
  if (!RegExp(pattern).hasMatch(value)) return 'Enter correct email';
  if (isEmailRegistered) return 'Email is already registered';
  return null;
}

String? validatorPassword(String? value) {
  if (value == null || value.length < 8) {
    return 'Password must be at least 8 characters';
  }
  return null;
}

String? validatorConfPassword({
  required String? value,
  required String password,
}) {
  if (value == null || value.length < 8) {
    return 'Password must be at least 8 characters';
  }
  if (value != password) {
    return 'Passwords don\'t match';
  }
  return null;
}
