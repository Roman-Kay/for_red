import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'send_code_event.dart';
part 'send_code_state.dart';

class SendCodeBloc extends Bloc<SendCodeEvent, SendCodeState> {
  final ApiService _apiService;

  SendCodeBloc({ApiService? apiService}) : _apiService = apiService ?? ApiService.create(), super(SendCodeInitial()) {
    on<SendCodeRequested>(_onSendCodeRequested);
  }

  Future<void> _onSendCodeRequested(SendCodeRequested event, Emitter<SendCodeState> emit) async {
    emit(SendCodeLoading());
    try {
      final response = await _apiService.sendCode({'telephone': event.telephone});
      emit(SendCodeSuccess(response));
    } on DioException catch (e) {
      // Обрабатываем ошибки Dio (например, 429)
      if (e.response != null && e.response!.data != null) {
        try {
          final errorResponse = SendCodeResponse.fromJson(e.response!.data as Map<String, dynamic>);
          emit(SendCodeError(errorResponse.message));
        } catch (_) {
          emit(SendCodeError(e.response?.data['message']?.toString() ?? 'Ошибка отправки кода'));
        }
      } else {
        emit(SendCodeError(e.message ?? 'Ошибка подключения'));
      }
    } catch (e) {
      emit(SendCodeError(e.toString()));
    }
  }
}
