part of 'donation_bloc.dart';

sealed class DonationEvent extends Equatable {
  const DonationEvent();

  @override
  List<Object> get props => [];
}

final class DonationLoadRequested extends DonationEvent {
  final int page;

  const DonationLoadRequested({this.page = 1});

  @override
  List<Object> get props => [page];
}
