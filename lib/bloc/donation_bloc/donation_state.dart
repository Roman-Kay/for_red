part of 'donation_bloc.dart';

sealed class DonationState extends Equatable {
  const DonationState();

  @override
  List<Object> get props => [];
}

final class DonationInitial extends DonationState {}

final class DonationLoading extends DonationState {}

final class DonationLoaded extends DonationState {
  final List<DonationItem> donations;
  final Pagination pagination;

  const DonationLoaded({required this.donations, required this.pagination});

  @override
  List<Object> get props => [donations, pagination];
}

final class DonationError extends DonationState {
  final String message;

  const DonationError(this.message);

  @override
  List<Object> get props => [message];
}
