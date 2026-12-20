/// Pure validation functions shared by the contact form and its provider.
class Validators {
  Validators._();

  static final RegExp _email =
      RegExp(r'^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$');
  static final RegExp _phone = RegExp(r'^\+?[0-9 ()\-]{7,20}$');

  static String? name(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Please enter your name';
    if (v.length < 2) return 'Name is too short';
    if (v.length > 80) return 'Name is too long';
    return null;
  }

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Please enter your email';
    if (v.length > 120 || !_email.hasMatch(v)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  static String? phone(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Please enter your phone number';
    final digits = v.replaceAll(RegExp(r'[^0-9]'), '');
    if (!_phone.hasMatch(v) || digits.length < 7 || digits.length > 15) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  static String? optionalText(String? value, {int max = 120}) {
    final v = value?.trim() ?? '';
    if (v.length > max) return 'Please keep this under $max characters';
    return null;
  }

  static String? message(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Please tell us how we can help';
    if (v.length < 10) return 'Please add a little more detail';
    if (v.length > 2000) return 'Message is too long (max 2000 characters)';
    return null;
  }
}
