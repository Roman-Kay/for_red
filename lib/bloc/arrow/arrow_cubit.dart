import 'package:flutter_bloc/flutter_bloc.dart';

class ArrowCubit extends Cubit<bool> {
  ArrowCubit() : super(false);

  void changePossition() => emit(!state);
  void resetToFalse() => emit(false);
}
