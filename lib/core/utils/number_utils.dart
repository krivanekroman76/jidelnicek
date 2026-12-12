/// Formatting and parsing helpers for numeric values such as ingredient amounts.
abstract final class NumberUtils {
  /// Formats a double concisely without trailing `.0` when whole.
  static String formatAmount(double amount) {
    if (amount == amount.roundToDouble()) {
      return amount.toInt().toString();
    }
    final formatted = amount.toStringAsFixed(2);
    return formatted.replaceFirst(RegExp(r'\.?0+$'), '');
  }

  /// Parses user-entered decimal numbers accepting both `.` and `,`.
  static double? parseAmount(String raw) {
    final normalized = raw.trim().replaceAll(',', '.');
    if (normalized.isEmpty) {
      return null;
    }
    return double.tryParse(normalized);
  }
}
