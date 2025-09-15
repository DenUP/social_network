String? validatorEmail(String? value) {
  if (value == null || value.isEmpty) return 'Enter correct email';
  final pattern = r'^[^@]+@[^@]+\.[^@]+';
  if (!RegExp(pattern).hasMatch(value)) return 'Enter correct email';
  return null;
}

String? validatorPhone(String? value) {
  if (value == null || value.isEmpty) {
    return null;
  }

  final regex = RegExp(r'^\+[0-9]{10,15}$');
  if (!regex.hasMatch(value)) {
    return 'Enter a valid phone number ( +79998887766 )';
  }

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
    return 'Both passwords must match';
  }
  return null;
}
