import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'achievements_event.dart';
part 'achievements_state.dart';

class AchievementsBloc extends Bloc<AchievementsEvent, AchievementsState> {
  final ApiService _apiService;

  AchievementsBloc({ApiService? apiService}) : _apiService = apiService ?? ApiService.create(), super(AchievementsInitial()) {
    on<AchievementsLoadRequested>(_onLoadRequested);
  }

  Future<void> _onLoadRequested(AchievementsLoadRequested event, Emitter<AchievementsState> emit) async {
    emit(AchievementsLoading());
    try {
      final response = await _apiService.fetchAchievements();
      emit(AchievementsLoaded(achievements: response.data));
    } on DioException catch (e) {
      String errorMessage = 'Ошибка загрузки достижений';
      if (e.response != null && e.response!.data != null) {
        final data = e.response!.data;
        if (data is Map<String, dynamic> && data.containsKey('message')) {
          errorMessage = data['message'].toString();
        }
      } else {
        errorMessage = e.message ?? errorMessage;
      }
      emit(AchievementsError(errorMessage));
    } catch (e) {
      emit(AchievementsError(e.toString()));
    }
  }
}

