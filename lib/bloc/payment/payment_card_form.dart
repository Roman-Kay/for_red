import 'package:bf_azim/models/models.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentCardForm extends Cubit<PaymentCardFormItem> {
  PaymentCardForm() : super(PaymentCardFormItem(number: '', date: '', cvc: ''));

  void changeNumber(String number) {
    return emit(PaymentCardFormItem(number: number, date: state.date, cvc: state.cvc));
  }

  void changeDate(String date) {
    return emit(PaymentCardFormItem(number: state.number, date: date, cvc: state.cvc));
  }

  void changeCvc(String cvc) {
    return emit(PaymentCardFormItem(number: state.number, date: state.date, cvc: cvc));
  }
}
