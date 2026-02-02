import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'payment_methods_event.dart';
part 'payment_methods_state.dart';

class PaymentMethodsBloc extends Bloc<PaymentMethodsEvent, PaymentMethodsState> {
  final ApiService _apiService;

  PaymentMethodsBloc({ApiService? apiService}) : _apiService = apiService ?? ApiService.create(), super(PaymentMethodsInitial()) {
    on<PaymentMethodsRequested>(_onPaymentMethodsRequested);
  }

  Future<void> _onPaymentMethodsRequested(PaymentMethodsRequested event, Emitter<PaymentMethodsState> emit) async {
    emit(PaymentMethodsLoading());
    try {
      final response = await _apiService.fetchPaymentMethods();
      emit(PaymentMethodsSuccess(methods: response.data));
    } on DioException catch (e) {
      emit(PaymentMethodsError(e.toString()));
    } catch (e) {
      emit(PaymentMethodsError(e.toString()));
    }
  }
}
