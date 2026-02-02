part of 'notification_token_bloc.dart';

sealed class NotificationTokenState extends Equatable {
  const NotificationTokenState();

  @override
  List<Object> get props => [];
}

final class NotificationTokenInitial extends NotificationTokenState {}

final class NotificationTokenLoading extends NotificationTokenState {}

final class NotificationTokenSuccess extends NotificationTokenState {}

final class NotificationTokenError extends NotificationTokenState {
  final String message;

  const NotificationTokenError(this.message);

  @override
  List<Object> get props => [message];
}

