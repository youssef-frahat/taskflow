import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  static String formatDueDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    final difference = target.difference(today).inDays;

    if (difference == 0) return 'Today';
    if (difference == 1) return 'Tomorrow';
    if (difference == -1) return 'Yesterday';
    if (difference < -1) return '${difference.abs()} days overdue';

    return DateFormat('MMM d, yyyy').format(date);
  }

  static String formatFull(DateTime date) {
    return DateFormat('EEEE, MMM d, yyyy').format(date);
  }
}
