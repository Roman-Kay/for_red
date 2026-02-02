part of 'verify_code_bloc.dart';

sealed class VerifyCodeEvent extends Equatable {
  const VerifyCodeEvent();

  @override
  List<Object> get props => [];
}

class VerifyCodeRequested extends VerifyCodeEvent {
  final String telephone;
  final String code;

  const VerifyCodeRequested({required this.telephone, required this.code});

  @override
  List<Object> get props => [telephone, code];
}
