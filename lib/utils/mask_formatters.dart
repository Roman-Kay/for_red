import 'package:flutter/services.dart';

class PhoneMaskFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final String text = newValue.text;
    final String digitsOnly = text.replaceAll(RegExp(r'[^\d]'), '');

    if (digitsOnly.isEmpty) {
      return newValue.copyWith(text: '');
    }

    if (digitsOnly.length > 10) {
      return oldValue;
    }

    String formatted = '';
    for (int i = 0; i < digitsOnly.length; i++) {
      if (i == 3) {
        formatted += ' ${digitsOnly[i]}';
      } else if (i == 6) {
        formatted += '-${digitsOnly[i]}';
      } else if (i == 8) {
        formatted += '-${digitsOnly[i]}';
      } else {
        formatted += digitsOnly[i];
      }
    }

    return newValue.copyWith(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  static bool isComplete(String text) {
    final String digitsOnly = text.replaceAll(RegExp(r'[^\d]'), '');
    return digitsOnly.length >= 10;
  }
}

class CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (digits.length > 16) return oldValue;

    String formatted = '';
    for (int i = 0; i < digits.length; i++) {
      if (i != 0 && i % 4 == 0) formatted += ' ';
      formatted += digits[i];
    }

    return newValue.copyWith(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  static bool isComplete(String text) {
    final digits = text.replaceAll(RegExp(r'[^0-9]'), '');
    return digits.length == 16;
  }
}

class CardDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (digits.length > 4) return oldValue;

    String formatted = '';
    for (int i = 0; i < digits.length; i++) {
      if (i == 2) formatted += '/';
      formatted += digits[i];
    }

    return newValue.copyWith(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  static bool isComplete(String text) {
    final digits = text.replaceAll(RegExp(r'[^0-9]'), '');
    return digits.length == 4;
  }
}

class CardCvcFormatter extends TextInputFormatter {
  final int maxLength;

  CardCvcFormatter({this.maxLength = 3});

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (digits.length > maxLength) return oldValue;

    return newValue.copyWith(
      text: digits,
      selection: TextSelection.collapsed(offset: digits.length),
    );
  }

  bool isComplete(String text) {
    final digits = text.replaceAll(RegExp(r'[^0-9]'), '');
    return digits.length == maxLength;
  }
}
