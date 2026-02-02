import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'categories_event.dart';
part 'categories_state.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  final ApiService _apiService;

  CategoriesBloc({ApiService? apiService})
      : _apiService = apiService ?? ApiService.create(),
        super(CategoriesInitial()) {
    on<CategoriesRequested>(_onCategoriesRequested);
  }

  Future<void> _onCategoriesRequested(CategoriesRequested event, Emitter<CategoriesState> emit) async {
    emit(CategoriesLoading());
    try {
      final response = await _apiService.fetchFeedbackCategories();
      emit(CategoriesSuccess(response.data));
    } on DioException catch (e) {
      if (e.response != null && e.response!.data != null) {
        try {
          final errorMessage = e.response?.data['message']?.toString() ?? 'Ошибка получения категорий';
          emit(CategoriesError(errorMessage));
        } catch (_) {
          emit(CategoriesError('Ошибка получения категорий'));
        }
      } else {
        emit(CategoriesError(e.message ?? 'Ошибка подключения'));
      }
    } catch (e) {
      emit(CategoriesError(e.toString()));
    }
  }
}
