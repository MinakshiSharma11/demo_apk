/// Formatting helpers used across the app. Kept dependency-free (no `intl`
/// package) so the project has zero extra pub dependencies to fetch.
class Formatters {
  Formatters._();

  /// Formats [amount] as Indian Rupees using the Indian digit-grouping
  /// convention, e.g. `2450000` -> `₹24,50,000.00`.
  ///
  /// Set [showDecimals] to `false` for a whole-rupee display, e.g. on
  /// summary cards where paise aren't shown.
  static String currency(num amount, {bool showDecimals = true}) {
    final bool isNegative = amount < 0;
    final num value = amount.abs();

    String integerPart;
    String decimalPart = '';

    if (showDecimals) {
      final String fixed = value.toStringAsFixed(2);
      final int dot = fixed.indexOf('.');
      integerPart = fixed.substring(0, dot);
      decimalPart = fixed.substring(dot + 1);
    } else {
      integerPart = value.round().toString();
    }

    final String formattedInt = _groupIndian(integerPart);
    final String sign = isNegative ? '-' : '';

    return showDecimals ? '$sign₹$formattedInt.$decimalPart' : '$sign₹$formattedInt';
  }

  /// Applies Indian-style digit grouping (last 3 digits, then groups of 2):
  /// `1842000` -> `18,42,000`.
  static String _groupIndian(String digits) {
    if (digits.length <= 3) return digits;

    final String lastThree = digits.substring(digits.length - 3);
    String rest = digits.substring(0, digits.length - 3);

    final List<String> groups = [];
    while (rest.length > 2) {
      groups.insert(0, rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) groups.insert(0, rest);

    return groups.isEmpty ? lastThree : '${groups.join(',')},$lastThree';
  }

  /// First letter of [name], uppercased, defaulting to `G` (Guest) when empty.
  static String initials(String name) {
    final String trimmed = name.trim();
    return trimmed.isEmpty ? 'G' : trimmed[0].toUpperCase();
  }

  static const List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  /// Today's date formatted to match the seed transaction data, e.g. `03 Jul 2026`.
  static String today() {
    final now = DateTime.now();
    return '${now.day.toString().padLeft(2, '0')} ${_months[now.month - 1]} ${now.year}';
  }
}
