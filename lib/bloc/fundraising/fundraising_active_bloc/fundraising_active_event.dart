part of 'fundraising_active_bloc.dart';

sealed class FundraisingActiveEvent extends Equatable {
  const FundraisingActiveEvent();

  @override
  List<Object> get props => [];
}

final class FundraisingActiveLoadInitial extends FundraisingActiveEvent {
  const FundraisingActiveLoadInitial();
}

final class FundraisingActiveLoadMore extends FundraisingActiveEvent {
  const FundraisingActiveLoadMore();
}

final class FundraisingActiveRefresh extends FundraisingActiveEvent {
  const FundraisingActiveRefresh();
}

final class FundraisingActiveSearch extends FundraisingActiveEvent {
  final String search;

  const FundraisingActiveSearch(this.search);

  @override
  List<Object> get props => [search];
}

final class FundraisingActiveUpdateFavorite extends FundraisingActiveEvent {
  final int itemId;
  final bool isFavorite;

  const FundraisingActiveUpdateFavorite(this.itemId, this.isFavorite);

  @override
  List<Object> get props => [itemId, isFavorite];
}
