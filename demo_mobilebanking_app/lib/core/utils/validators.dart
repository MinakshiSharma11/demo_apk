/// Small, dependency-free form validators shared across auth screens.
class Validators {
  Validators._();

  static final RegExp _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  static bool isValidEmail(String value) => _emailPattern.hasMatch(value.trim());

  static bool isNotEmpty(String value) => value.trim().isNotEmpty;

  static final RegExp _indianMobilePattern = RegExp(r'^[6-9]\d{9}$');

  static bool isValidIndianMobile(String value) {
    var digits = value.trim().replaceAll(RegExp(r'[\s-]'), '');

    if (digits.startsWith('+91')) {
      digits = digits.substring(3);
    } else if (digits.startsWith('91') && digits.length == 12) {
      digits = digits.substring(2);
    }

    return _indianMobilePattern.hasMatch(digits);
  }
}