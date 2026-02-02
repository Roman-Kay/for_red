import 'package:bf_azim/main.dart';
import 'package:bf_azim/models/models.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileSettingsForm extends Cubit<ProfileSettigsFormItem> {
  ProfileSettingsForm() : super(ProfileSettigsFormItem(phone: phone, name: name, email: email));

  void changePhone(String phone) {
    return emit(ProfileSettigsFormItem(phone: phone, name: state.name, email: state.email));
  }

  void changeName(String name) {
    return emit(ProfileSettigsFormItem(phone: state.phone, name: name, email: state.email));
  }

  void changeEmail(String email) {
    return emit(ProfileSettigsFormItem(phone: state.phone, name: state.name, email: email));
  }
}
