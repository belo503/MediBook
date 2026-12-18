import '../../variant.dart';

String? validatePatientName(String? v) {
  if (v == null || v.trim().isEmpty) {
    return 'Enter the patient name';
  }
  return null;
}

String? validatePhone(String? v) {
  if (v == null || v.trim().isEmpty) {
    return 'Enter a phone number';
  }
  if (v.length != 11 || !v.startsWith(phonePrefix)) {
    return 'Enter a valid 11-digit phone starting with $phonePrefix';
  }
  return null;
}

String? validateDate(String? v) {
  if (v == null || v.trim().isEmpty) {
    return 'Choose a date';
  }
  return null;
}

String? validateTime(String? v) {
  if (v == null || v.trim().isEmpty) {
    return 'Choose a time';
  }
  return null;
}

String? validateEmail(String? v) {
  if (v == null || v.trim().isEmpty) {
    return 'Enter an email';
  }
  return null;
}

String? validatePassword(String? v) {
  if (v == null || v.trim().isEmpty) {
    return 'Enter a password';
  }
  return null;
}
