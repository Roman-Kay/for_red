import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'faq_event.dart';
part 'faq_state.dart';

class FaqBloc extends Bloc<FaqEvent, FaqState> {
  final ApiService _apiService;

  FaqBloc({ApiService? apiService}) : _apiService = apiService ?? ApiService.create(), super(FaqInitial()) {
    on<FaqLoadRequested>(_onLoadRequested);
  }

  Future<void> _onLoadRequested(FaqLoadRequested event, Emitter<FaqState> emit) async {
    emit(FaqLoading());
    try {
      final response = await _apiService.fetchFaq();
      emit(FaqLoaded(response.data));
    } on DioException catch (e) {
      if (e.response != null && e.response!.data != null) {
        emit(FaqError(e.response?.data['message']?.toString() ?? 'Ошибка загрузки FAQ'));
      } else {
        emit(FaqError(e.message ?? 'Ошибка подключения'));
      }
    } catch (e) {
      emit(FaqError(e.toString()));
    }
  }
}
