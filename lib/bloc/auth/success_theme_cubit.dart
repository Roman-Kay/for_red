import 'package:flutter_bloc/flutter_bloc.dart';

class SuccessThemeCubit extends Cubit<bool> {
  SuccessThemeCubit() : super(false);

  void showSuccess() => emit(true);

  void hide() => emit(false);
}
