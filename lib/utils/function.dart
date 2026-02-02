String formatPhoneForDisplay(String phone) {
  final String digitsOnly = phone.replaceAll(RegExp(r'[^\d]'), '');
  if (digitsOnly.length < 10) {
    return phone;
  }
  
  // Если номер начинается с 7 или 8 и длина >= 11, пропускаем первую цифру
  String workingDigits = digitsOnly;
  if ((digitsOnly.startsWith('7') || digitsOnly.startsWith('8')) && digitsOnly.length >= 11) {
    workingDigits = digitsOnly.substring(1);
  }
  
  final String code = workingDigits.substring(0, 3);
  final String firstPart = workingDigits.substring(3, 6);
  final String secondPart = workingDigits.substring(6, 8);
  final String thirdPart = workingDigits.substring(8, 10);
  return '+7 ($code) $firstPart-$secondPart-$thirdPart';
}

String cleanPhoneNumber(String phone) {
  // Удаляем все символы кроме цифр
  return phone.replaceAll(RegExp(r'[^\d]'), '');
}

bool isSameDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

String formatDonationDate(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final yesterday = today.subtract(const Duration(days: 1));
  final current = DateTime(date.year, date.month, date.day);

  if (isSameDay(current, today)) {
    return 'Сегодня';
  }
  if (isSameDay(current, yesterday)) {
    return 'Вчера';
  }

  const months = ['января', 'февраля', 'марта', 'апреля', 'мая', 'июня', 'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря'];

  final base = '${date.day} ${months[date.month - 1]}';

  if (date.year == now.year) {
    return base;
  }

  return '$base ${date.year} года';
}
