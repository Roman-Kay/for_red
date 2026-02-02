import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';

class ResendTimerCubit extends Cubit<int> {
  ResendTimerCubit() : super(32) {
    _startTimer();
  }

  Timer? _timer;
  static const int _resendTimerSeconds = 32;

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state > 0) {
        emit(state - 1);
      } else {
        timer.cancel();
      }
    });
  }

  void reset() {
    emit(_resendTimerSeconds);
    _startTimer();
  }
}

