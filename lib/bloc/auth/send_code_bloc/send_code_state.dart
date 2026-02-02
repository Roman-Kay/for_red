part of 'send_code_bloc.dart';

sealed class SendCodeState extends Equatable {
  const SendCodeState();

  @override
  List<Object> get props => [];
}

final class SendCodeInitial extends SendCodeState {}

final class SendCodeLoading extends SendCodeState {}

final class SendCodeSuccess extends SendCodeState {
  final SendCodeResponse response;

  const SendCodeSuccess(this.response);

  @override
  List<Object> get props => [response];
}

final class SendCodeError extends SendCodeState {
  final String message;

  const SendCodeError(this.message);

  @override
  List<Object> get props => [message];
}
