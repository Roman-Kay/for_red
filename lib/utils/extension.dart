extension PriceFormat on num {
  String get cleanPrice {
    // если число целое → убираем ".0"
    if (this % 1 == 0) {
      return toInt().toString();
    }

    // дробное → убираем лишние нули
    return toString().replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
  }
}
