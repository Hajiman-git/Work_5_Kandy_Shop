bool isValidString(String? value) {
  if (value == null) return false;
  return value.trim().isNotEmpty;
}

bool isValidPositiveNumber(double value) {
  return value > 0;
}

bool isValidPositiveInt(int value) {
  return value > 0;
}

bool isValidEmail(String email) {
  if (!isValidString(email)) return false;
  return email.contains('@') && email.contains('.');
}

bool isValidDate(DateTime date) {
  return date.isAfter(DateTime(2020, 1, 1));
}