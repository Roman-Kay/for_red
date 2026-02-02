part of 'fundraising_favorite_closed_bloc.dart';

sealed class FundraisingFavoriteClosedEvent extends Equatable {
  const FundraisingFavoriteClosedEvent();

  @override
  List<Object> get props => [];
}

final class FundraisingFavoriteClosedLoadInitial extends FundraisingFavoriteClosedEvent {
  const FundraisingFavoriteClosedLoadInitial();
}

final class FundraisingFavoriteClosedLoadMore extends FundraisingFavoriteClosedEvent {
  const FundraisingFavoriteClosedLoadMore();
}

final class FundraisingFavoriteClosedRefresh extends FundraisingFavoriteClosedEvent {
  const FundraisingFavoriteClosedRefresh();
}

final class FundraisingFavoriteClosedSearch extends FundraisingFavoriteClosedEvent {
  final String search;

  const FundraisingFavoriteClosedSearch(this.search);

  @override
  List<Object> get props => [search];
}

final class FundraisingFavoriteClosedToggleFavorite extends FundraisingFavoriteClosedEvent {
  final int itemId;
  final bool isCurrentlyFavorite;

  const FundraisingFavoriteClosedToggleFavorite(this.itemId, {required this.isCurrentlyFavorite});

  @override
  List<Object> get props => [itemId, isCurrentlyFavorite];
}
