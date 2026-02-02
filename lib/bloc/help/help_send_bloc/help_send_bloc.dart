import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'help_send_event.dart';
part 'help_send_state.dart';

class HelpSendBloc extends Bloc<HelpSendEvent, HelpSendState> {
  final ApiService _apiService;

  HelpSendBloc({ApiService? apiService})
      : _apiService = apiService ?? ApiService.create(),
        super(HelpSendInitial()) {
    on<HelpSendRequested>(_onHelpSendRequested);
  }

  Future<void> _onHelpSendRequested(HelpSendRequested event, Emitter<HelpSendState> emit) async {
    emit(HelpSendLoading());
    try {
      final body = {
        'type': event.type,
        'name': event.name,
        'telephone': event.telephone,
        'email': event.email,
        'message': event.message,
      };

      final response = await _apiService.sendFeedback(body);
      if (response.code == 201) {
        emit(HelpSendSuccess(
          message: response.message,
          feedback: response.feedback,
        ));
      } else {
        emit(HelpSendError(response.message));
      }
    } on DioException catch (e) {
      if (e.response != null && e.response!.data != null) {
        try {
          final errorMessage = e.response?.data['message']?.toString() ?? 'Ошибка отправки обратной связи';
          emit(HelpSendError(errorMessage));
        } catch (_) {
          emit(HelpSendError('Ошибка отправки обратной связи'));
        }
      } else {
        emit(HelpSendError(e.message ?? 'Ошибка подключения'));
      }
    } catch (e) {
      emit(HelpSendError(e.toString()));
    }
  }
}
