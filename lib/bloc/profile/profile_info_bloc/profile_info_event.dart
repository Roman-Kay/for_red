part of 'profile_info_bloc.dart';

sealed class ProfileInfoEvent extends Equatable {
  const ProfileInfoEvent();

  @override
  List<Object> get props => [];
}

final class ProfileInfoRequested extends ProfileInfoEvent {
  const ProfileInfoRequested();
}
