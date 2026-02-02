import 'package:bf_azim/api/api.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

part 'profile_edit_event.dart';
part 'profile_edit_state.dart';

class ProfileEditBloc extends Bloc<ProfileEditEvent, ProfileEditState> {
  final ApiService _apiService;
  final FlutterSecureStorage _secureStorage;

  ProfileEditBloc({ApiService? apiService, FlutterSecureStorage? secureStorage})
    : _apiService = apiService ?? ApiService.create(),
      _secureStorage = secureStorage ?? const FlutterSecureStorage(),
      super(ProfileEditInitial()) {
    on<ProfileEditRequested>(_onProfileEditRequested);
  }

  Future<void> _onProfileEditRequested(ProfileEditRequested event, Emitter<ProfileEditState> emit) async {
    // Проверяем наличие токена
    final token = await _secureStorage.read(key: 'auth_token');
    if (token == null || token.isEmpty) {
      emit(ProfileEditError('Токен авторизации не найден'));
      return;
    }

    emit(ProfileEditLoading());
    try {
      // Формируем тело запроса
      final body = <String, dynamic>{};
      if (event.name != null && event.name!.isNotEmpty) {
        body['name'] = event.name;
      }
      if (event.telephone != null && event.telephone!.isNotEmpty) {
        body['telephone'] = event.telephone;
      }
      if (event.lastName != null && event.lastName!.isNotEmpty) {
        body['last_name'] = event.lastName;
      }
      if (event.email != null && event.email!.isNotEmpty) {
        body['email'] = event.email;
      }
      if (event.birthday != null && event.birthday!.isNotEmpty) {
        body['birthday'] = event.birthday;
      }
      if (event.address != null && event.address!.isNotEmpty) {
        body['address'] = event.address;
      }

      final response = await _apiService.updateProfile(body);
      if (response.code == 200) {
        emit(ProfileEditSuccess(response.message));
      } else {
        emit(ProfileEditError(response.message));
      }
    } on DioException catch (e) {
      if (e.response != null && e.response!.data != null) {
        try {
          final errorMessage = e.response?.data['message']?.toString() ?? 'Ошибка обновления профиля';
          emit(ProfileEditError(errorMessage));
        } catch (_) {
          emit(ProfileEditError('Ошибка обновления профиля'));
        }
      } else {
        emit(ProfileEditError(e.message ?? 'Ошибка подключения'));
      }
    } catch (e) {
      emit(ProfileEditError(e.toString()));
    }
  }
}
