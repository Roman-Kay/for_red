part of 'profile_edit_bloc.dart';

sealed class ProfileEditEvent extends Equatable {
  const ProfileEditEvent();

  @override
  List<Object> get props => [];
}

final class ProfileEditRequested extends ProfileEditEvent {
  final String? name;
  final String? telephone;
  final String? lastName;
  final String? email;
  final String? birthday;
  final String? address;

  const ProfileEditRequested({this.name, this.telephone, this.lastName, this.email, this.birthday, this.address});

  @override
  List<Object> get props => [name ?? '', telephone ?? '', lastName ?? '', email ?? '', birthday ?? '', address ?? ''];
}
