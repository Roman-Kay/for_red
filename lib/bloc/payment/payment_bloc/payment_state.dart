part of 'payment_bloc.dart';

sealed class PaymentState extends Equatable {
  const PaymentState();

  @override
  List<Object> get props => [];
}

final class PaymentInitial extends PaymentState {}

final class PaymentLoading extends PaymentState {}

final class PaymentSuccess extends PaymentState {
  final PaymentResponse response;

  const PaymentSuccess({required this.response});

  @override
  List<Object> get props => [response];
}

final class PaymentError extends PaymentState {
  final String message;

  const PaymentError(this.message);

  @override
  List<Object> get props => [message];
}

final class PaymentStatusChecking extends PaymentState {}

final class PaymentStatusCheckSuccess extends PaymentState {
  final PaymentResponse response;

  const PaymentStatusCheckSuccess({required this.response});

  @override
  List<Object> get props => [response];
}

final class PaymentStatusCheckError extends PaymentState {
  final String message;

  const PaymentStatusCheckError(this.message);

  @override
  List<Object> get props => [message];
}
