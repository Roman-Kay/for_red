import 'package:bf_azim/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileDataState {
  final String phone;
  final String name;
  final String email;

  ProfileDataState({
    required this.phone,
    required this.name,
    required this.email,
  });

  ProfileDataState copyWith({
    String? phone,
    String? name,
    String? email,
  }) {
    return ProfileDataState(
      phone: phone ?? this.phone,
      name: name ?? this.name,
      email: email ?? this.email,
    );
  }
}

class ProfileDataCubit extends Cubit<ProfileDataState> {
  ProfileDataCubit()
      : super(ProfileDataState(
          phone: phone,
          name: name,
          email: email,
        ));

  void updatePhone(String newPhone) {
    phone = newPhone;
    emit(state.copyWith(phone: newPhone));
  }

  void updateName(String newName) {
    name = newName;
    emit(state.copyWith(name: newName));
  }

  void updateEmail(String newEmail) {
    email = newEmail;
    emit(state.copyWith(email: newEmail));
  }

  void updateAll({
    String? phone,
    String? name,
    String? email,
  }) {
    if (phone != null) {
      phone = phone;
    }
    if (name != null) {
      name = name;
    }
    if (email != null) {
      email = email;
    }
    emit(state.copyWith(phone: phone, name: name, email: email));
  }
}

