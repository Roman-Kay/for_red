part of 'fundraising_close_bloc.dart';

sealed class FundraisingCloseEvent extends Equatable {
  const FundraisingCloseEvent();

  @override
  List<Object> get props => [];
}

final class FundraisingCloseLoadInitial extends FundraisingCloseEvent {
  const FundraisingCloseLoadInitial();
}

final class FundraisingCloseLoadMore extends FundraisingCloseEvent {
  const FundraisingCloseLoadMore();
}

final class FundraisingCloseRefresh extends FundraisingCloseEvent {
  const FundraisingCloseRefresh();
}

final class FundraisingCloseSearch extends FundraisingCloseEvent {
  final String search;

  const FundraisingCloseSearch(this.search);

  @override
  List<Object> get props => [search];
}

final class FundraisingCloseUpdateFavorite extends FundraisingCloseEvent {
  final int itemId;
  final bool isFavorite;

  const FundraisingCloseUpdateFavorite(this.itemId, this.isFavorite);

  @override
  List<Object> get props => [itemId, isFavorite];
}
