part of 'payment_methods_bloc.dart';

sealed class PaymentMethodsEvent extends Equatable {
  const PaymentMethodsEvent();

  @override
  List<Object> get props => [];
}

final class PaymentMethodsRequested extends PaymentMethodsEvent {
  const PaymentMethodsRequested();
}
