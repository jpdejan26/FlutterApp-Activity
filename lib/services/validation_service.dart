class ValidationService {
  const ValidationService();

  String? requiredField(String? value) {
    if (value == null || value.isEmpty) return 'Required';
    return null;
  }

  String? email(String? value) {
    if (value == null || !value.contains('@')) return 'Enter valid email';
    return null;
  }

  String? confirmPassword(String? value, String password) {
    if (value != password) return 'Passwords must match';
    return null;
  }
}


