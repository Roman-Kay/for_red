part of 'notification_token_bloc.dart';

sealed class NotificationTokenEvent extends Equatable {
  const NotificationTokenEvent();

  @override
  List<Object> get props => [];
}

final class SendNotificationTokenRequested extends NotificationTokenEvent {
  final String token;
  final String deviceId;
  final String platform;

  const SendNotificationTokenRequested({required this.token, required this.deviceId, required this.platform});

  @override
  List<Object> get props => [token, deviceId, platform];
}
