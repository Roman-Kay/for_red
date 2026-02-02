import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'payment_event.dart';
part 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final ApiService _apiService;

  PaymentBloc({ApiService? apiService}) : _apiService = apiService ?? ApiService.create(), super(PaymentInitial()) {
    on<PaymentRequested>(_onPaymentRequested);
    on<PaymentStatusCheckRequested>(_onPaymentStatusCheckRequested);
  }

  Future<void> _onPaymentRequested(PaymentRequested event, Emitter<PaymentState> emit) async {
    emit(PaymentLoading());
    try {
      final body = event.request.toJson();
      // Удаляем null значения из body
      body.removeWhere((key, value) => value == null);

      final response = await _apiService.createPayment(body);
      emit(PaymentSuccess(response: response));
    } on DioException catch (e) {
      String errorMessage = 'Ошибка создания платежа';
      if (e.response != null && e.response!.data != null) {
        try {
          errorMessage = e.response?.data['message']?.toString() ?? errorMessage;
        } catch (_) {}
      }
      emit(PaymentError(errorMessage));
    } catch (e) {
      emit(PaymentError(e.toString()));
    }
  }

  Future<void> _onPaymentStatusCheckRequested(PaymentStatusCheckRequested event, Emitter<PaymentState> emit) async {
    emit(PaymentStatusChecking());
    try {
      final response = await _apiService.checkPaymentStatus(event.paymentId);
      // Проверяем paid: true для успешной оплаты
      if (response.paid == true) {
        emit(PaymentStatusCheckSuccess(response: response));
      } else {
        emit(PaymentStatusCheckError(response.message));
      }
    } on DioException catch (e) {
      String errorMessage = 'Ошибка проверки статуса оплаты';
      if (e.response != null && e.response!.data != null) {
        try {
          errorMessage = e.response?.data['message']?.toString() ?? errorMessage;
        } catch (_) {}
      }
      emit(PaymentStatusCheckError(errorMessage));
    } catch (e) {
      emit(PaymentStatusCheckError(e.toString()));
    }
  }
}
