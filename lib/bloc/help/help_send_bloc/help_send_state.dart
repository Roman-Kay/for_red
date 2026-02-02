part of 'help_send_bloc.dart';

sealed class HelpSendState extends Equatable {
  const HelpSendState();
  
  @override
  List<Object> get props => [];
}

final class HelpSendInitial extends HelpSendState {}

final class HelpSendLoading extends HelpSendState {}

final class HelpSendSuccess extends HelpSendState {
  final String message;
  final FeedbackData feedback;

  const HelpSendSuccess({
    required this.message,
    required this.feedback,
  });

  @override
  List<Object> get props => [message, feedback];
}

final class HelpSendError extends HelpSendState {
  final String message;

  const HelpSendError(this.message);

  @override
  List<Object> get props => [message];
}
