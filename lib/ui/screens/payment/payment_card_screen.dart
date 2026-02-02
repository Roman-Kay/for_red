import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/payment/payment_card_form.dart';
import 'package:bf_azim/main.dart';
import 'package:bf_azim/models/payment/payment_card_form.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar.dart';
import 'package:bf_azim/ui/widgets/buttons/bool_button.dart';
import 'package:bf_azim/ui/widgets/buttons/close_small_button.dart';
import 'package:bf_azim/ui/widgets/text_field/custom_text_field.dart';
import 'package:bf_azim/utils/mask_formatters.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class PaymentCardScreen extends StatelessWidget {
  PaymentCardScreen({super.key});
  final TextEditingController controllerNumber = TextEditingController();
  final TextEditingController controllerDate = TextEditingController();
  final TextEditingController controllerCvc = TextEditingController();
  final FocusNode focusNodeNumber = FocusNode();
  final FocusNode focusNodeDate = FocusNode();
  final FocusNode focusNodeCvc = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: BlocProvider(
            create: (context) => PaymentCardForm(),
            child: SafeArea(
              child: BlocBuilder<PaymentCardForm, PaymentCardFormItem>(
                builder: (context, state) {
                  bool allChoosen = state.number.replaceAll(' ', '').length == 16 && state.date.length == 5 && state.cvc.length == 3;
                  return Stack(
                    children: [
                      Column(
                        children: [
                          SizedBox(height: 18.h),
                          TopBar(label: 'Привязать карту', removePading: true),
                          SizedBox(height: 16.h),
                          AnimatedBuilder(
                            animation: focusNodeNumber,
                            builder: (context, _) {
                              final hasFocus = focusNodeNumber.hasFocus;
                              return CustomTextField(
                                focusNode: focusNodeNumber,
                                controller: controllerNumber,
                                bigContentPadding: true,
                                inputFormatters: [CardNumberFormatter()],
                                hintText: 'Номер карты',
                                onEditingComplete: () {},
                                sufixIcon: hasFocus ? CloseSmallButton(onPressed: () => controllerNumber.clear()) : null,
                                onChanged: (number) {
                                  if (controllerNumber.text.replaceAll(' ', '').length == 16) {
                                    FocusScope.of(context).requestFocus(focusNodeDate);
                                  }
                                  context.read<PaymentCardForm>().changeNumber(number);
                                },
                                keyboardType: TextInputType.phone,
                              );
                            },
                          ),
                          SizedBox(height: 8.h),
                          Row(
                            spacing: 8.w,
                            children: [
                              Expanded(
                                child: AnimatedBuilder(
                                  animation: focusNodeDate,
                                  builder: (context, _) {
                                    final hasFocus = focusNodeDate.hasFocus;
                                    return CustomTextField(
                                      focusNode: focusNodeDate,
                                      controller: controllerDate,
                                      bigContentPadding: true,
                                      inputFormatters: [CardDateFormatter()],
                                      onEditingComplete: () {},
                                      onChanged: (date) {
                                        if (controllerDate.text.length == 5) {
                                          FocusScope.of(context).requestFocus(focusNodeCvc);
                                        }
                                        context.read<PaymentCardForm>().changeDate(date);
                                      },
                                      sufixIcon: hasFocus ? CloseSmallButton(onPressed: () => controllerDate.clear()) : null,
                                      hintText: 'Срок действия',
                                      keyboardType: TextInputType.phone,
                                    );
                                  },
                                ),
                              ),
                              Expanded(
                                child: AnimatedBuilder(
                                  animation: focusNodeDate,
                                  builder: (context, _) {
                                    final hasFocus = focusNodeDate.hasFocus;
                                    return CustomTextField(
                                      focusNode: focusNodeCvc,
                                      controller: controllerCvc,
                                      bigContentPadding: true,
                                      inputFormatters: [CardCvcFormatter()],
                                      sufixIcon: hasFocus ? CloseSmallButton(onPressed: () => controllerCvc.clear()) : null,
                                      onChanged: (cvc) {
                                        if (controllerCvc.text.length == 3) {
                                          FocusScope.of(context).unfocus();
                                        }
                                        context.read<PaymentCardForm>().changeCvc(cvc);
                                      },
                                      hintText: 'Код',
                                      keyboardType: TextInputType.phone,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 16.h,
                        child: BoolButton(
                          onPressed: allChoosen ? () {} : null,
                          text: phone == '' ? 'Оплатить' : 'Добавить',
                          canTap: allChoosen,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
