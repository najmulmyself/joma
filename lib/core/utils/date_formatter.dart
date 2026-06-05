import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  static final DateFormat _displayFormat = DateFormat('dd/MM/yyyy');
  static final DateFormat _displayWithTime = DateFormat('dd/MM/yyyy hh:mm a');
  static final DateFormat _monthYear = DateFormat('MMMM yyyy');
  static final DateFormat _dayMonth = DateFormat('dd MMM');

  static String toDisplay(DateTime date) => _displayFormat.format(date);
  static String toDisplayWithTime(DateTime date) => _displayWithTime.format(date);
  static String toMonthYear(DateTime date) => _monthYear.format(date);
  static String toDayMonth(DateTime date) => _dayMonth.format(date);
  static String toRelative(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inDays == 0) return 'আজ';
    if (diff.inDays == 1) return 'গতকাল';
    if (diff.inDays < 7) return '${diff.inDays} দিন আগে';
    return _displayFormat.format(date);
  }
}
