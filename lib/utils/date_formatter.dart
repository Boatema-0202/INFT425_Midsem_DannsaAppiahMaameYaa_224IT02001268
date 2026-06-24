/// Shared date-formatting helpers used across screens.
class DateFormatter {
  DateFormatter._();

  /// Formats [date] as `dd/MM/yyyy`.
  static String dayMonthYear(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    return '$day/$month/$year';
  }
}
