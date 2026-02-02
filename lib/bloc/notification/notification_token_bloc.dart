import 'package:bf_azim/api/api.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:convert';
part 'notification_token_event.dart';
part 'notification_token_state.dart';

class NotificationTokenBloc extends Bloc<NotificationTokenEvent, NotificationTokenState> {
  final ApiService _apiService;

  NotificationTokenBloc({ApiService? apiService}) : _apiService = apiService ?? ApiService.create(), super(NotificationTokenInitial()) {
    on<SendNotificationTokenRequested>(_onSendNotificationTokenRequested);
  }

  Future<void> _onSendNotificationTokenRequested(SendNotificationTokenRequested event, Emitter<NotificationTokenState> emit) async {
    emit(NotificationTokenLoading());
    try {
      final requestBody = {'token': event.token, 'device_id': event.deviceId, 'platform': event.platform};
      final requestJson = jsonEncode(requestBody);
      
      debugPrint('=== NotificationToken Request ===');
      debugPrint('URL: POST /api/v1/notifications/token');
      debugPrint('Request Body: $requestJson');
      
      // Копируем request в буфер обмена
      await Clipboard.setData(ClipboardData(text: 'REQUEST:\n$requestJson\n\n'));
      
      await _apiService.sendNotificationToken(requestBody);
      
      final responseText = 'Response: Success (200 OK)';
      debugPrint('=== NotificationToken Response ===');
      debugPrint('Status: 200 OK');
      debugPrint('Response: Success');
      debugPrint('===============================');
      
      // Копируем response в буфер обмена (добавляем к request)
      await Clipboard.setData(ClipboardData(text: 'REQUEST:\n$requestJson\n\nRESPONSE:\n$responseText'));
      
      emit(NotificationTokenSuccess());
    } on DioException catch (e) {
      final requestBody = {'token': event.token, 'device_id': event.deviceId, 'platform': event.platform};
      final requestJson = jsonEncode(requestBody);
      
      String responseText;
      if (e.response != null && e.response!.data != null) {
        responseText = 'Status: ${e.response?.statusCode}\nError: ${jsonEncode(e.response!.data)}';
      } else {
        responseText = 'Error: ${e.message}';
      }
      
      debugPrint('=== NotificationToken Error ===');
      debugPrint('Status: ${e.response?.statusCode ?? 'No status'}');
      if (e.response != null && e.response!.data != null) {
        debugPrint('Response Body: ${e.response!.data}');
      } else {
        debugPrint('Error Message: ${e.message}');
      }
      debugPrint('=============================');
      
      // Копируем request и error response в буфер обмена
      await Clipboard.setData(ClipboardData(text: 'REQUEST:\n$requestJson\n\nRESPONSE:\n$responseText'));
      
      String errorMessage = 'Ошибка отправки токена уведомлений';
      if (e.response != null && e.response!.data != null) {
        final data = e.response!.data;
        if (data is Map<String, dynamic> && data.containsKey('message')) {
          errorMessage = data['message'].toString();
        }
      } else {
        errorMessage = e.message ?? errorMessage;
      }
      emit(NotificationTokenError(errorMessage));
    } catch (e) {
      emit(NotificationTokenError(e.toString()));
    }
  }
}
