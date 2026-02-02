part of 'payment_bloc.dart';

sealed class PaymentEvent extends Equatable {
  const PaymentEvent();

  @override
  List<Object> get props => [];
}

final class PaymentRequested extends PaymentEvent {
  final PaymentRequest request;

  const PaymentRequested({required this.request});

  @override
  List<Object> get props => [request];
}

final class PaymentStatusCheckRequested extends PaymentEvent {
  final String paymentId;

  const PaymentStatusCheckRequested({required this.paymentId});

  @override
  List<Object> get props => [paymentId];
}
