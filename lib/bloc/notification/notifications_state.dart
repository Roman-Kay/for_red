part of 'notifications_bloc.dart';

sealed class NotificationsState extends Equatable {
  const NotificationsState();

  @override
  List<Object> get props => [];
}

final class NotificationsInitial extends NotificationsState {}

final class NotificationsLoading extends NotificationsState {
  final List<NotificationApiItem> items;
  final bool isInitialLoad;

  const NotificationsLoading({this.items = const [], this.isInitialLoad = true});

  @override
  List<Object> get props => [items, isInitialLoad];
}

final class NotificationsLoaded extends NotificationsState {
  final List<NotificationApiItem> items;
  final Pagination pagination;
  final bool hasReachedMax;

  const NotificationsLoaded({required this.items, required this.pagination, required this.hasReachedMax});

  @override
  List<Object> get props => [items, pagination, hasReachedMax];

  NotificationsLoaded copyWith({List<NotificationApiItem>? items, Pagination? pagination, bool? hasReachedMax}) {
    return NotificationsLoaded(
      items: items ?? this.items,
      pagination: pagination ?? this.pagination,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }
}

final class NotificationsError extends NotificationsState {
  final String message;
  final List<NotificationApiItem> items;

  const NotificationsError(this.message, {this.items = const []});

  @override
  List<Object> get props => [message, items];
}

