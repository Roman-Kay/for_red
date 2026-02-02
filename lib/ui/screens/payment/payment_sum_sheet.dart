import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/main.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/ui/screens/payment/components/choose_sum_button.dart';
import 'package:bf_azim/ui/screens/payment/payment_method_sheet.dart';
import 'package:bf_azim/ui/widgets/bars/navigation_bar.dart';
import 'package:bf_azim/ui/widgets/buttons/bool_button.dart';
import 'package:bf_azim/ui/widgets/buttons/close_small_button.dart';
import 'package:bf_azim/ui/widgets/sheets/custom_sheet.dart';
import 'package:bf_azim/ui/widgets/text_field/custom_text_field.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentSumSheet extends StatefulWidget {
  final FundraisingItem fundraisingItem;

  const PaymentSumSheet({super.key, required this.fundraisingItem});

  @override
  State<PaymentSumSheet> createState() => _PaymentSumSheetState();
}

class _PaymentSumSheetState extends State<PaymentSumSheet> {
  final TextEditingController sumController = TextEditingController();
  final FocusNode sumFocusNode = FocusNode();

  @override
  void dispose() {
    sumController.dispose();
    sumFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int sumForEndFundraizing = widget.fundraisingItem.price ?? 0 - (widget.fundraisingItem.price ?? 0);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: ValueListenableBuilder(
          valueListenable: sumController,
          builder: (context, value, _) {
            return Column(
              children: [
                SizedBox(height: 24.h),
                CustomTextField(
                  focusNode: sumFocusNode,
                  controller: sumController,
                  backgroundColor: AppColors.greyF0Color,
                  showRubleSymbol: true,
                  keyboardType: TextInputType.numberWithOptions(),
                  sufixIcon: CloseSmallButton(onPressed: () => sumController.clear()),
                ),
                SizedBox(height: 8.h),
                Row(
                  spacing: 8.w,
                  children: [
                    ChooseSumButton(
                      text: '100 ₽',
                      width: 92.w,
                      onPressed: () => sumController.text = '100 ₽',
                      isChoose: sumController.text == '100 ₽',
                    ),
                    ChooseSumButton(
                      text: '500 ₽',
                      width: 92.w,
                      onPressed: () => sumController.text = '500 ₽',
                      isChoose: sumController.text == '500 ₽',
                    ),
                    Expanded(
                      child: ChooseSumButton(
                        text: 'Закрыть сбор',
                        onPressed: () => sumController.text = '${sumForEndFundraizing.cleanPrice} ₽',
                        isChoose: sumController.text == '${sumForEndFundraizing.cleanPrice} ₽',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                ChooseSumButton(
                  text: 'Оформить подписку',
                  onPressed: () {
                    if (phone == '') {
                      context.router.push(AuthPhoneRoute());
                    } else {
                      context.router.push(PaymentSubscribeRoute());
                    }
                  },
                  isChoose: false,
                ),

                SizedBox(height: 24.h),
                BoolButton(
                  text: 'Помочь',
                  canTap: sumController.text.isNotEmpty,
                  onPressed: phone != ''
                      ? () {
                          final amount = int.tryParse(sumController.text.replaceAll(RegExp(r'[^\d]'), '')) ?? 0;
                          if (amount > 0) {
                            showCustomSheet(
                              context: context,
                              arrowVersion: true,
                              label: 'Способ оплаты',
                              color: AppColors.whiteColor,
                              child: PaymentMethodSheet(
                                collectionId: widget.fundraisingItem.id,
                                amount: amount,
                                collectionTitle: widget.fundraisingItem.title,
                              ),
                            );
                          }
                        }
                      : () {
                          final amount = int.tryParse(sumController.text.replaceAll(RegExp(r'[^\d]'), '')) ?? 0;
                          if (amount > 0) {
                            showCustomSheet(
                              context: context,
                              arrowVersion: true,
                              label: 'Способ оплаты',
                              color: AppColors.whiteColor,
                              child: PaymentMethodSheet(
                                collectionId: widget.fundraisingItem.id,
                                amount: amount,
                                collectionTitle: widget.fundraisingItem.title,
                              ),
                            );
                          }
                        },
                ),
                SizedBox(height: 16.h),
              ],
            );
          },
        ),
      ),
    );
  }
}
