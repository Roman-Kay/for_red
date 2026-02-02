part of 'fundraising_favorite_active_bloc.dart';

sealed class FundraisingFavoriteActiveEvent extends Equatable {
  const FundraisingFavoriteActiveEvent();

  @override
  List<Object> get props => [];
}

final class FundraisingFavoriteActiveLoadInitial extends FundraisingFavoriteActiveEvent {
  const FundraisingFavoriteActiveLoadInitial();
}

final class FundraisingFavoriteActiveLoadMore extends FundraisingFavoriteActiveEvent {
  const FundraisingFavoriteActiveLoadMore();
}

final class FundraisingFavoriteActiveRefresh extends FundraisingFavoriteActiveEvent {
  const FundraisingFavoriteActiveRefresh();
}

final class FundraisingFavoriteActiveSearch extends FundraisingFavoriteActiveEvent {
  final String search;

  const FundraisingFavoriteActiveSearch(this.search);

  @override
  List<Object> get props => [search];
}

final class FundraisingFavoriteActiveToggleFavorite extends FundraisingFavoriteActiveEvent {
  final int itemId;
  final bool isCurrentlyFavorite;

  const FundraisingFavoriteActiveToggleFavorite(this.itemId, {required this.isCurrentlyFavorite});

  @override
  List<Object> get props => [itemId, isCurrentlyFavorite];
}
