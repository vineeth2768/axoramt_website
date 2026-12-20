/// Display formatting helpers.
class Formatters {
  Formatters._();

  /// Shown wherever a value is missing.
  static const String missing = '—';

  /// Groups an amount the Indian way: 12345678.5 -> 1,23,45,678.50.
  /// Negative values render as -₹25,000.00 when a symbol is passed.
  static String amount(double? value, {String symbol = ''}) {
    if (value == null) return missing;
    final negative = value < 0;
    final fixed = value.abs().toStringAsFixed(2);
    final parts = fixed.split('.');
    final grouped = _indianGrouping(parts[0]);
    return '${negative ? '-' : ''}$symbol$grouped.${parts[1]}';
  }

  static String _indianGrouping(String digits) {
    if (digits.length <= 3) return digits;
    final last3 = digits.substring(digits.length - 3);
    var rest = digits.substring(0, digits.length - 3);
    final buffer = <String>[];
    while (rest.length > 2) {
      buffer.insert(0, rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) buffer.insert(0, rest);
    return '${buffer.join(',')},$last3';
  }
}
