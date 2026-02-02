part of 'verify_code_bloc.dart';

sealed class VerifyCodeState extends Equatable {
  const VerifyCodeState();

  @override
  List<Object> get props => [];
}

final class VerifyCodeInitial extends VerifyCodeState {}

final class VerifyCodeLoading extends VerifyCodeState {}

final class VerifyCodeSuccess extends VerifyCodeState {
  final LoginResponse response;

  const VerifyCodeSuccess(this.response);

  @override
  List<Object> get props => [response];
}

final class VerifyCodeError extends VerifyCodeState {
  final String message;

  const VerifyCodeError(this.message);

  @override
  List<Object> get props => [message];
}
