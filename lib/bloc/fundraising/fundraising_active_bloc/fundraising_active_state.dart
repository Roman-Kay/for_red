part of 'fundraising_active_bloc.dart';

sealed class FundraisingActiveState extends Equatable {
  const FundraisingActiveState();

  @override
  List<Object> get props => [];
}

final class FundraisingActiveInitial extends FundraisingActiveState {}

final class FundraisingActiveLoading extends FundraisingActiveState {
  final List<FundraisingItem> items;
  final bool isInitialLoad;

  const FundraisingActiveLoading({this.items = const [], this.isInitialLoad = true});

  @override
  List<Object> get props => [items, isInitialLoad];
}

final class FundraisingActiveLoaded extends FundraisingActiveState {
  final List<FundraisingItem> items;
  final Pagination pagination;
  final bool hasReachedMax;

  const FundraisingActiveLoaded({required this.items, required this.pagination, required this.hasReachedMax});

  @override
  List<Object> get props => [items, pagination, hasReachedMax];

  FundraisingActiveLoaded copyWith({List<FundraisingItem>? items, Pagination? pagination, bool? hasReachedMax}) {
    return FundraisingActiveLoaded(
      items: items ?? this.items,
      pagination: pagination ?? this.pagination,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }
}

final class FundraisingActiveError extends FundraisingActiveState {
  final String message;
  final List<FundraisingItem> items;

  const FundraisingActiveError(this.message, {this.items = const []});

  @override
  List<Object> get props => [message, items];
}
