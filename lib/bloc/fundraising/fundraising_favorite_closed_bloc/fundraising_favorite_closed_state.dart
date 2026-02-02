part of 'fundraising_favorite_closed_bloc.dart';

sealed class FundraisingFavoriteClosedState extends Equatable {
  const FundraisingFavoriteClosedState();

  @override
  List<Object> get props => [];
}

final class FundraisingFavoriteClosedInitial extends FundraisingFavoriteClosedState {}

final class FundraisingFavoriteClosedLoading extends FundraisingFavoriteClosedState {
  final List<FundraisingItem> items;
  final bool isInitialLoad;

  const FundraisingFavoriteClosedLoading({this.items = const [], this.isInitialLoad = true});

  @override
  List<Object> get props => [items, isInitialLoad];
}

final class FundraisingFavoriteClosedLoaded extends FundraisingFavoriteClosedState {
  final List<FundraisingItem> items;
  final Pagination pagination;
  final bool hasReachedMax;

  const FundraisingFavoriteClosedLoaded({required this.items, required this.pagination, required this.hasReachedMax});

  @override
  List<Object> get props => [items, pagination, hasReachedMax];

  FundraisingFavoriteClosedLoaded copyWith({List<FundraisingItem>? items, Pagination? pagination, bool? hasReachedMax}) {
    return FundraisingFavoriteClosedLoaded(
      items: items ?? this.items,
      pagination: pagination ?? this.pagination,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }
}

final class FundraisingFavoriteClosedError extends FundraisingFavoriteClosedState {
  final String message;
  final List<FundraisingItem> items;
  final bool isNotFound;

  const FundraisingFavoriteClosedError(this.message, {this.items = const [], this.isNotFound = false});

  @override
  List<Object> get props => [message, items, isNotFound];
}
