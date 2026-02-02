part of 'send_code_bloc.dart';

sealed class SendCodeEvent extends Equatable {
  const SendCodeEvent();

  @override
  List<Object> get props => [];
}

final class SendCodeRequested extends SendCodeEvent {
  final String telephone;

  const SendCodeRequested(this.telephone);

  @override
  List<Object> get props => [telephone];
}
