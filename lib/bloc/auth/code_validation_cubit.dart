import 'package:flutter_bloc/flutter_bloc.dart';

class CodeValidationCubit extends Cubit<bool> {
  CodeValidationCubit() : super(false);

  static const int _codeLength = 4;
  static const String _validCode = '1234';

  bool validateCode(String code) {
    if (code == _validCode) {
      emit(false);
      return true;
    } else {
      emit(true);
      return false;
    }
  }

  void clearError() {
    emit(false);
  }

  void setError() {
    emit(true);
  }

  void onPinChanged(String value) {
    if (value.length != _codeLength) {
      emit(false);
    }
  }
}
