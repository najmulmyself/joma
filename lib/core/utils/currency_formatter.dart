import 'package:intl/intl.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  static final NumberFormat _formatter = NumberFormat('#,##,##0', 'en_IN');

  /// Format as BDT: ৳ ১২,৫০০
  static String format(double amount) {
    return '৳ ${_formatter.format(amount)}';
  }

  /// Format without symbol: ১২,৫০০
  static String formatNoSymbol(double amount) {
    return _formatter.format(amount);
  }

  /// Parse a formatted string back to double
  static double parse(String value) {
    final cleaned = value.replaceAll(RegExp(r'[৳,\s]'), '');
    return double.tryParse(cleaned) ?? 0.0;
  }
}
