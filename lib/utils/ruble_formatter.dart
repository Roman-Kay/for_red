import 'package:flutter/services.dart';

class RubleFormatter extends TextInputFormatter {
  static const String rubleSymbol = ' ₽';

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String text = newValue.text;
    int selectionIndex = newValue.selection.baseOffset;

    // Удаляем все символы ₽ из текста
    String textWithoutRuble = text.replaceAll(rubleSymbol, '');

    // Разрешаем только цифры и точку
    String filteredText = textWithoutRuble.replaceAll(RegExp(r'[^\d.]'), '');

    // Ограничиваем количество точек (только одна точка)
    final List<String> parts = filteredText.split('.');
    if (parts.length > 2) {
      filteredText = '${parts[0]}.${parts.sublist(1).join()}';
    }

    // Если текст не пустой, добавляем ₽ в конец
    if (filteredText.isNotEmpty) {
      text = '$filteredText$rubleSymbol';
      // Убеждаемся, что курсор не попадает после символа ₽
      if (selectionIndex >= text.length) {
        selectionIndex = text.length - 1;
      }
      // Если курсор пытается быть после ₽, перемещаем его перед ₽
      if (selectionIndex == text.length) {
        selectionIndex = text.length - 1;
      }
    } else {
      text = '';
      selectionIndex = 0;
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }

  /// Получает текст без символа рубля.
  ///
  /// Args:
  ///   text (String): Текст с символом рубля.
  /// Returns:
  ///   String: Текст без символа рубля.
  /// Raises:
  ///   None
  static String getTextWithoutRuble(String text) {
    return text.replaceAll(rubleSymbol, '');
  }
}
