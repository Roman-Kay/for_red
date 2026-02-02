import 'package:bf_azim/models/models.dart';

/// Репозиторий для работы с данными сборов средств.
///
/// Предоставляет методы для загрузки данных с бэкенда.
/// В будущем здесь будут реальные API вызовы.
abstract class FundraisingRepository {
  /// Загружает список всех сборов с бэкенда.
  ///
  /// Returns:
  ///   Список всех сборов (активные и завершенные).
  /// Raises:
  ///   Exception: При ошибке загрузки данных.
  Future<List<FundraisingItem>> fetchAllFundraisingItems();

  /// Обновляет статус избранного для элемента сбора.
  ///
  /// Args:
  ///   itemId: Идентификатор элемента сбора.
  ///   isLoved: Новый статус избранного.
  /// Returns:
  ///   Обновленный элемент сбора.
  /// Raises:
  ///   Exception: При ошибке обновления.
  Future<FundraisingItem> updateLoveStatus(String itemId, bool isLoved);
}

/// Реализация репозитория для работы с API.
///
/// TODO: Реализовать реальные HTTP запросы через dio или http пакет.
class FundraisingRepositoryImpl implements FundraisingRepository {
  @override
  Future<List<FundraisingItem>> fetchAllFundraisingItems() async {
    // TODO: Реализовать реальный API вызов
    // Пример:
    // final response = await http.get(Uri.parse('$baseUrl/api/fundraising'));
    // return (response.data as List).map((json) => FundraisingItem.fromJson(json)).toList();
    
    // Временная заглушка - возвращаем пустой список
    // В реальности здесь будет парсинг JSON ответа от бэкенда
    return [];
  }

  @override
  Future<FundraisingItem> updateLoveStatus(String itemId, bool isLoved) async {
    // TODO: Реализовать реальный API вызов
    // Пример:
    // final response = await http.patch(
    //   Uri.parse('$baseUrl/api/fundraising/$itemId/love'),
    //   body: {'love': isLoved},
    // );
    // return FundraisingItem.fromJson(response.data);
    
    throw UnimplementedError('Метод будет реализован после подключения API');
  }
}

