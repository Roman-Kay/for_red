import 'package:flutter_bloc/flutter_bloc.dart';

class CheckPhoneNumber extends Cubit<bool> {
  CheckPhoneNumber() : super(false);

  void updatePhone(bool isComplete) => emit(isComplete);
}
