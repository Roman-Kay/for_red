part of 'help_send_bloc.dart';

sealed class HelpSendEvent extends Equatable {
  const HelpSendEvent();

  @override
  List<Object> get props => [];
}

final class HelpSendRequested extends HelpSendEvent {
  final String type;
  final String name;
  final String telephone;
  final String email;
  final String message;

  const HelpSendRequested({
    required this.type,
    required this.name,
    required this.telephone,
    required this.email,
    required this.message,
  });

  @override
  List<Object> get props => [type, name, telephone, email, message];
}
