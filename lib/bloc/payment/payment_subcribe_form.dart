import 'package:bf_azim/models/payment/payment_subcribe_form.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentSubcribeForm extends Cubit<PaymentSubcribeFormItem> {
  PaymentSubcribeForm() : super(PaymentSubcribeFormItem(sum: '', periud: 'Ежедневно', method: ''));

  void changeSum(String sum) {
    return emit(PaymentSubcribeFormItem(sum: sum, periud: state.periud, method: state.method));
  }

  void changePeriud(String periud) {
    return emit(PaymentSubcribeFormItem(sum: state.sum, periud: periud, method: state.method));
  }

  void changeMethod(String method) {
    if (method == state.method) {
      return emit(PaymentSubcribeFormItem(sum: state.sum, periud: state.periud, method: ''));
    } else {
      return emit(PaymentSubcribeFormItem(sum: state.sum, periud: state.periud, method: method));
    }
  }
}
