import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

part 'verify_code_event.dart';
part 'verify_code_state.dart';

class VerifyCodeBloc extends Bloc<VerifyCodeEvent, VerifyCodeState> {
  final ApiService _apiService;
  final FlutterSecureStorage _secureStorage;

  VerifyCodeBloc({ApiService? apiService, FlutterSecureStorage? secureStorage})
    : _apiService = apiService ?? ApiService.create(),
      _secureStorage = secureStorage ?? const FlutterSecureStorage(),
      super(VerifyCodeInitial()) {
    on<VerifyCodeRequested>(_onVerifyCodeRequested);
  }

  Future<void> _onVerifyCodeRequested(VerifyCodeRequested event, Emitter<VerifyCodeState> emit) async {
    emit(VerifyCodeLoading());
    try {
      final response = await _apiService.login({'telephone': event.telephone, 'code': event.code});

      if (response.code == 200) {
        // Поддерживаем оба формата: новый (user и token на верхнем уровне) и старый (payload)
        final user = response.user ?? response.payload?.user;
        final token = response.token ?? response.payload?.token;

        if (user != null && token != null) {
          // Сохраняем токен в безопасном хранилище
          await _secureStorage.write(key: 'auth_token', value: token);
          await _secureStorage.write(key: 'user_id', value: user.id.toString());
          await _secureStorage.write(key: 'user_telephone', value: user.telephone);

          emit(VerifyCodeSuccess(response));
        } else {
          emit(VerifyCodeError(response.message));
        }
      } else {
        emit(VerifyCodeError(response.message));
      }
    } on DioException catch (e) {
      // Обрабатываем ошибки Dio (например, 401)
      if (e.response != null && e.response!.data != null) {
        try {
          final errorResponse = LoginResponse.fromJson(e.response!.data as Map<String, dynamic>);
          emit(VerifyCodeError(errorResponse.message));
        } catch (_) {
          emit(VerifyCodeError(e.response?.data['message']?.toString() ?? 'Ошибка авторизации'));
        }
      } else {
        emit(VerifyCodeError(e.message ?? 'Ошибка подключения'));
      }
    } catch (e) {
      emit(VerifyCodeError(e.toString()));
    }
  }
}
