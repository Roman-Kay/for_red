import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'partners_event.dart';
part 'partners_state.dart';

class PartnersBloc extends Bloc<PartnersEvent, PartnersState> {
  final ApiService _apiService;

  PartnersBloc({ApiService? apiService}) : _apiService = apiService ?? ApiService.create(), super(PartnersInitial()) {
    on<PartnersLoadRequested>(_onLoadRequested);
  }

  Future<void> _onLoadRequested(PartnersLoadRequested event, Emitter<PartnersState> emit) async {
    emit(PartnersLoading());
    try {
      final response = await _apiService.fetchPartners();
      emit(PartnersLoaded(response.data));
    } on DioException catch (e) {
      if (e.response != null && e.response!.data != null) {
        emit(PartnersError(e.response?.data['message']?.toString() ?? 'Ошибка загрузки партнеров'));
      } else {
        emit(PartnersError(e.message ?? 'Ошибка подключения'));
      }
    } catch (e) {
      emit(PartnersError(e.toString()));
    }
  }
}
