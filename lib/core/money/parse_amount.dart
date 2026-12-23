import 'package:intl/intl.dart';

/// Reads an amount typed in whole units of [currency], such as `1,500.50`, as minor units; null
/// when it is not one. A comma groups thousands, or stands for the point as in `500,50`. Never goes through a double, which could lose a centavo.
int? parseAmount(String text, String currency) {
  final digits = NumberFormat.simpleCurrency(name: currency).decimalDigits ?? 2;
  final typed = text.trim();
  final plain = _grouped.hasMatch(typed)
      ? typed.replaceAll(',', '')
      : _commaForPoint.hasMatch(typed)
      ? typed.replaceAll(',', '.')
      : typed;
  final match = _amount.firstMatch(plain);
  if (match == null) return null;
  final fraction = match.group(2) ?? '';
  if (fraction.length > digits) return null;
  return int.parse('${match.group(1)}${fraction.padRight(digits, '0')}');
}

final RegExp _amount = RegExp(r'^(\d{1,12})(?:\.(\d*))?$');
final RegExp _grouped = RegExp(r'^\d{1,3}(,\d{3})+(\.\d*)?$');
final RegExp _commaForPoint = RegExp(r'^\d+,\d{1,2}$');
