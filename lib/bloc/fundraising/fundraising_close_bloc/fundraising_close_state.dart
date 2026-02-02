part of 'fundraising_close_bloc.dart';

sealed class FundraisingCloseState extends Equatable {
  const FundraisingCloseState();

  @override
  List<Object> get props => [];
}

final class FundraisingCloseInitial extends FundraisingCloseState {}

final class FundraisingCloseLoading extends FundraisingCloseState {
  final List<FundraisingItem> items;
  final bool isInitialLoad;

  const FundraisingCloseLoading({this.items = const [], this.isInitialLoad = true});

  @override
  List<Object> get props => [items, isInitialLoad];
}

final class FundraisingCloseLoaded extends FundraisingCloseState {
  final List<FundraisingItem> items;
  final Pagination pagination;
  final bool hasReachedMax;

  const FundraisingCloseLoaded({required this.items, required this.pagination, required this.hasReachedMax});

  @override
  List<Object> get props => [items, pagination, hasReachedMax];

  FundraisingCloseLoaded copyWith({List<FundraisingItem>? items, Pagination? pagination, bool? hasReachedMax}) {
    return FundraisingCloseLoaded(
      items: items ?? this.items,
      pagination: pagination ?? this.pagination,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }
}

final class FundraisingCloseError extends FundraisingCloseState {
  final String message;
  final List<FundraisingItem> items;

  const FundraisingCloseError(this.message, {this.items = const []});

  @override
  List<Object> get props => [message, items];
}
