import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

part 'profile_info_event.dart';
part 'profile_info_state.dart';

class ProfileInfoBloc extends Bloc<ProfileInfoEvent, ProfileInfoState> {
  final ApiService _apiService;
  final FlutterSecureStorage _secureStorage;

  ProfileInfoBloc({ApiService? apiService, FlutterSecureStorage? secureStorage})
      : _apiService = apiService ?? ApiService.create(),
        _secureStorage = secureStorage ?? const FlutterSecureStorage(),
        super(ProfileInfoInitial()) {
    on<ProfileInfoRequested>(_onProfileInfoRequested);
  }

  Future<void> _onProfileInfoRequested(ProfileInfoRequested event, Emitter<ProfileInfoState> emit) async {
    // Проверяем наличие токена
    final token = await _secureStorage.read(key: 'auth_token');
    if (token == null || token.isEmpty) {
      emit(ProfileInfoError('Токен авторизации не найден'));
      return;
    }

    emit(ProfileInfoLoading());
    try {
      final response = await _apiService.fetchProfile();
      if (response.data != null) {
        emit(ProfileInfoSuccess(response.data!));
      } else {
        emit(ProfileInfoError('Ошибка получения профиля'));
      }
    } on DioException catch (e) {
      if (e.response != null && e.response!.data != null) {
        try {
          final errorMessage = e.response?.data['message']?.toString() ?? 'Ошибка получения профиля';
          emit(ProfileInfoError(errorMessage));
        } catch (_) {
          emit(ProfileInfoError('Ошибка получения профиля'));
        }
      } else {
        emit(ProfileInfoError(e.message ?? 'Ошибка подключения'));
      }
    } catch (e) {
      emit(ProfileInfoError(e.toString()));
    }
  }
}
