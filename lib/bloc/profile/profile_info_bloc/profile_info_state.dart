part of 'profile_info_bloc.dart';

sealed class ProfileInfoState extends Equatable {
  const ProfileInfoState();
  
  @override
  List<Object> get props => [];
}

final class ProfileInfoInitial extends ProfileInfoState {}

final class ProfileInfoLoading extends ProfileInfoState {}

final class ProfileInfoSuccess extends ProfileInfoState {
  final ProfileInfo profileInfo;

  const ProfileInfoSuccess(this.profileInfo);

  @override
  List<Object> get props => [profileInfo];
}

final class ProfileInfoError extends ProfileInfoState {
  final String message;

  const ProfileInfoError(this.message);

  @override
  List<Object> get props => [message];
}
