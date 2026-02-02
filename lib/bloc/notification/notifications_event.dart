part of 'notifications_bloc.dart';

sealed class NotificationsEvent extends Equatable {
  const NotificationsEvent();

  @override
  List<Object> get props => [];
}

final class NotificationsLoadInitial extends NotificationsEvent {
  const NotificationsLoadInitial();
}

final class NotificationsLoadMore extends NotificationsEvent {
  const NotificationsLoadMore();
}

final class NotificationsRefresh extends NotificationsEvent {
  const NotificationsRefresh();
}

