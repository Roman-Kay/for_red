part of 'fundraising_favorite_active_bloc.dart';

sealed class FundraisingFavoriteActiveState extends Equatable {
  const FundraisingFavoriteActiveState();

  @override
  List<Object> get props => [];
}

final class FundraisingFavoriteActiveInitial extends FundraisingFavoriteActiveState {}

final class FundraisingFavoriteActiveLoading extends FundraisingFavoriteActiveState {
  final List<FundraisingItem> items;
  final bool isInitialLoad;

  const FundraisingFavoriteActiveLoading({this.items = const [], this.isInitialLoad = true});

  @override
  List<Object> get props => [items, isInitialLoad];
}

final class FundraisingFavoriteActiveLoaded extends FundraisingFavoriteActiveState {
  final List<FundraisingItem> items;
  final Pagination pagination;
  final bool hasReachedMax;

  const FundraisingFavoriteActiveLoaded({required this.items, required this.pagination, required this.hasReachedMax});

  @override
  List<Object> get props => [items, pagination, hasReachedMax];

  FundraisingFavoriteActiveLoaded copyWith({List<FundraisingItem>? items, Pagination? pagination, bool? hasReachedMax}) {
    return FundraisingFavoriteActiveLoaded(
      items: items ?? this.items,
      pagination: pagination ?? this.pagination,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }
}

final class FundraisingFavoriteActiveError extends FundraisingFavoriteActiveState {
  final String message;
  final List<FundraisingItem> items;
  final bool isNotFound;

  const FundraisingFavoriteActiveError(this.message, {this.items = const [], this.isNotFound = false});

  @override
  List<Object> get props => [message, items, isNotFound];
}
