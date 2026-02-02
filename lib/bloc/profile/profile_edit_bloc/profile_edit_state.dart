part of 'profile_edit_bloc.dart';

sealed class ProfileEditState extends Equatable {
  const ProfileEditState();
  
  @override
  List<Object> get props => [];
}

final class ProfileEditInitial extends ProfileEditState {}

final class ProfileEditLoading extends ProfileEditState {}

final class ProfileEditSuccess extends ProfileEditState {
  final String message;

  const ProfileEditSuccess(this.message);

  @override
  List<Object> get props => [message];
}

final class ProfileEditError extends ProfileEditState {
  final String message;

  const ProfileEditError(this.message);

  @override
  List<Object> get props => [message];
}
