part of 'payment_methods_bloc.dart';

sealed class PaymentMethodsState extends Equatable {
  const PaymentMethodsState();

  @override
  List<Object> get props => [];
}

final class PaymentMethodsInitial extends PaymentMethodsState {}

final class PaymentMethodsLoading extends PaymentMethodsState {}

final class PaymentMethodsSuccess extends PaymentMethodsState {
  final List<PaymentMethod> methods;

  const PaymentMethodsSuccess({required this.methods});

  @override
  List<Object> get props => [methods];
}

final class PaymentMethodsError extends PaymentMethodsState {
  final String message;

  const PaymentMethodsError(this.message);

  @override
  List<Object> get props => [message];
}
