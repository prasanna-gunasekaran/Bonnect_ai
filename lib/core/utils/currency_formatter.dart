import 'package:intl/intl.dart';

/// Deterministic INR currency formatting using Indian numbering format.
abstract final class CurrencyFormatter {
  static final NumberFormat _inrWhole = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  static final NumberFormat _inrDecimal = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  static String formatInr(double amount) {
    if (amount == amount.roundToDouble()) {
      return _inrWhole.format(amount);
    }
    return _inrDecimal.format(amount);
  }
}
