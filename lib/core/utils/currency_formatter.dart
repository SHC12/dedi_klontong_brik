import 'package:flutter/services.dart';

class CurrencyFormatter {
  static String digitsOnly(String s) => s.replaceAll(RegExp(r'[^0-9]'), '');

  static String format(String digits, {bool withPrefix = true}) {
    if (digits.isEmpty) return '';
    final b = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      final rev = digits.length - i;
      b.write(digits[i]);
      if ((rev - 1) % 3 == 0 && i != digits.length - 1) b.write('.');
    }
    final s = b.toString();
    return withPrefix ? 'Rp $s' : s;
  }

  static String toRaw(String formatted) => digitsOnly(formatted);
  static String fromNumber(num value, {bool withPrefix = true}) =>
      format(value.toStringAsFixed(0), withPrefix: withPrefix);
}

class CurrencyInputFormatter extends TextInputFormatter {
  const CurrencyInputFormatter();

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final raw = CurrencyFormatter.digitsOnly(newValue.text);
    final fmt = CurrencyFormatter.format(raw, withPrefix: true);
    return TextEditingValue(
      text: fmt,
      selection: TextSelection.collapsed(offset: fmt.length),
    );
  }
}
