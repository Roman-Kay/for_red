part of 'partners_bloc.dart';

sealed class PartnersState extends Equatable {
  const PartnersState();

  @override
  List<Object> get props => [];
}

final class PartnersInitial extends PartnersState {}

final class PartnersLoading extends PartnersState {}

final class PartnersLoaded extends PartnersState {
  final List<PartnerItem> items;

  const PartnersLoaded(this.items);

  @override
  List<Object> get props => [items];
}

final class PartnersError extends PartnersState {
  final String message;

  const PartnersError(this.message);

  @override
  List<Object> get props => [message];
}
