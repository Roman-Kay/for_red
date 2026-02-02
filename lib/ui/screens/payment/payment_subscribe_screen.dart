import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/payment/payment_bloc/payment_bloc.dart';
import 'package:bf_azim/bloc/payment/payment_methods_bloc/payment_methods_bloc.dart';
import 'package:bf_azim/bloc/payment/payment_subcribe_form.dart';
import 'package:bf_azim/main.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/ui/screens/payment/components/choose_subcribe_button.dart';
import 'package:bf_azim/ui/screens/payment/components/payment_method_button.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar.dart';
import 'package:bf_azim/ui/widgets/buttons/bool_button.dart';
import 'package:bf_azim/ui/widgets/text_field/custom_text_field.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class PaymentSubscribeScreen extends StatefulWidget {
  const PaymentSubscribeScreen({super.key});

  @override
  State<PaymentSubscribeScreen> createState() => _PaymentSubscribeScreenState();
}

class _PaymentSubscribeScreenState extends State<PaymentSubscribeScreen> {
  final TextEditingController sumController = TextEditingController();
  final List<String> listOfPeriud = ['Ежедневно', 'Eженедельно', 'Ежемесячно'];
  String? _paymentId;

  String _getImageForType(String type) {
    switch (type) {
      case 'sbp':
        return AppImages.sbp;
      case 'bank_card':
        return AppImages.card;
      case 'sberbank':
        return AppImages.sber;
      default:
        return AppImages.card;
    }
  }

  double _getImageHeightForType(String type) {
    switch (type) {
      case 'sbp':
        return 18.h;
      case 'bank_card':
        return 20.h;
      case 'sberbank':
        return 18.h;
      default:
        return 20.h;
    }
  }

  String _mapIntervalToApi(String periud) {
    switch (periud) {
      case 'Ежедневно':
        return 'day';
      case 'Eженедельно':
        return 'week';
      case 'Ежемесячно':
        return 'month';
      default:
        return 'month';
    }
  }

  Future<void> _createPayment(BuildContext context, PaymentMethod method, String sum, String periud) async {
    final amount = int.tryParse(sum.replaceAll(RegExp(r'[^\d]'), '')) ?? 0;
    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Введите корректную сумму'), backgroundColor: Colors.red));
      return;
    }

    final paymentBloc = context.read<PaymentBloc>();
    // Для подписки используем специальный ID 99999999999
    final returnUrl = 'https://bf-azim.ru/share/payment/99999999999';
    final interval = _mapIntervalToApi(periud);

    final request = PaymentRequest(
      amount: amount,
      donationType: 'fond',
      collectionId: null,
      paymentMethodType: method.type,
      returnUrl: returnUrl,
      subscription: true,
      interval: interval,
    );

    paymentBloc.add(PaymentRequested(request: request));
  }

  Future<void> _launchPaymentUrl(BuildContext context, String url) async {
    try {
      final uri = Uri.parse(url);
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Не удалось открыть ссылку'), backgroundColor: Colors.red));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Ошибка при открытии ссылки: $e'), backgroundColor: Colors.red));
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => PaymentSubcribeForm()),
        BlocProvider(create: (context) => PaymentMethodsBloc()..add(const PaymentMethodsRequested())),
        BlocProvider(create: (context) => PaymentBloc()),
      ],
      child: BlocListener<PaymentBloc, PaymentState>(
        listener: (context, state) {
          if (state is PaymentSuccess) {
            setState(() {
              _paymentId = state.response.paymentId;
            });
            if (state.response.paymentUrl != null && state.response.paymentUrl!.isNotEmpty) {
              _launchPaymentUrl(context, state.response.paymentUrl!);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('URL оплаты не получен'), backgroundColor: Colors.red));
            }
          } else if (state is PaymentError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
          } else if (state is PaymentStatusCheckSuccess) {
            if (state.response.paid == true) {
              try {
                router.push(const PaymentSuccessRoute());
              } catch (e) {
                router.pushNamed('/payment_success_screen');
              }
            }
          }
        },
        child: Scaffold(
          body: SafeArea(
            child: BlocBuilder<PaymentSubcribeForm, PaymentSubcribeFormItem>(
              builder: (context, formState) {
                final bool allChosen = formState.sum.isNotEmpty && formState.periud.isNotEmpty && formState.method.isNotEmpty;
                return Stack(
                  children: [
                    Column(
                      children: [
                        SizedBox(height: 18.h),
                        TopBar(label: 'Подписка'),
                        SizedBox(height: 10.h),
                        Expanded(
                          child: ListView(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 16.h),
                                    Text(
                                      'Сумма оплаты',
                                      style: TextStyle(
                                        color: AppColors.blackColor,
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: -0.10,
                                      ),
                                    ),
                                    SizedBox(height: 16.h),
                                    CustomTextField(
                                      focusNode: FocusNode(),
                                      controller: sumController,
                                      showRubleSymbol: true,
                                      onChanged: (sum) => context.read<PaymentSubcribeForm>().changeSum(sum),
                                      hintText: 'Введите сумму',
                                    ),
                                    SizedBox(height: 16.h),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 35.h,
                                child: ListView.separated(
                                  itemCount: listOfPeriud.length,
                                  scrollDirection: Axis.horizontal,
                                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                                  itemBuilder: (BuildContext context, int index) {
                                    final String periud = listOfPeriud[index];
                                    return ChooseSubcribeButton(
                                      isChoose: formState.periud == periud,
                                      text: periud,
                                      onPressed: () => context.read<PaymentSubcribeForm>().changePeriud(periud),
                                    );
                                  },
                                  separatorBuilder: (BuildContext context, int index) => SizedBox(width: 4.w),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 32.h),
                                    Text(
                                      'Способ оплаты',
                                      style: TextStyle(color: AppColors.blackColor, fontSize: 20.sp, fontWeight: FontWeight.w600),
                                    ),
                                    SizedBox(height: 16.h),
                                    BlocBuilder<PaymentMethodsBloc, PaymentMethodsState>(
                                      builder: (context, methodsState) {
                                        if (methodsState is PaymentMethodsLoading) {
                                          return Center(
                                            child: Padding(padding: EdgeInsets.all(16.h), child: AdaptiveLoadingIndicator()),
                                          );
                                        }
                                        if (methodsState is PaymentMethodsError) {
                                          return Center(
                                            child: Padding(padding: EdgeInsets.all(16.h), child: Text('Ошибка загрузки методов оплаты')),
                                          );
                                        }
                                        if (methodsState is PaymentMethodsSuccess) {
                                          return Column(
                                            children: [
                                              ...methodsState.methods.map((method) {
                                                String? title;
                                                String text;

                                                if (method.type == 'sbp') {
                                                  text = method.title;
                                                  title = null;
                                                } else {
                                                  if (method.last4 != null) {
                                                    text = '**${method.last4}';
                                                    title = method.title;
                                                  } else {
                                                    text = method.title;
                                                    title = null;
                                                  }
                                                }

                                                return Padding(
                                                  padding: EdgeInsets.only(bottom: 8.h),
                                                  child: PaymentMethodButton(
                                                    onPressed: () {
                                                      context.read<PaymentSubcribeForm>().changeMethod(method.type);
                                                    },
                                                    image: _getImageForType(method.type),
                                                    isChoose: formState.method == method.type,
                                                    heightImage: _getImageHeightForType(method.type),
                                                    title: title,
                                                    text: text,
                                                    white: true,
                                                  ),
                                                );
                                              }),
                                              SizedBox(height: 8.h),
                                              PaymentMethodButton(
                                                onPressed: () => context.router.push(PaymentCardRoute()),
                                                image: AppImages.cardAdd,
                                                heightImage: 20.h,
                                                text: 'Привязать новую карту',
                                                white: true,
                                              ),
                                            ],
                                          );
                                        }
                                        return SizedBox.shrink();
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      left: 16.w,
                      right: 16.w,
                      bottom: 16.h,
                      child: BlocBuilder<PaymentBloc, PaymentState>(
                        builder: (context, paymentState) {
                          final isCreating = paymentState is PaymentLoading;
                          final isChecking = paymentState is PaymentStatusChecking;
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_paymentId != null) ...[
                                BoolButton(
                                  text: isChecking ? 'Проверка...' : 'Проверить оплату',
                                  canTap: !isChecking,
                                  onPressed: isChecking
                                      ? null
                                      : () {
                                          context.read<PaymentBloc>().add(PaymentStatusCheckRequested(paymentId: _paymentId!));
                                        },
                                ),
                                SizedBox(height: 8.h),
                              ],
                              BoolButton(
                                text: isCreating ? 'Создание...' : 'Оформить подписку',
                                canTap: allChosen && !isCreating,
                                onPressed: (allChosen && !isCreating)
                                    ? () {
                                        final formState = context.read<PaymentSubcribeForm>().state;
                                        final methodsState = context.read<PaymentMethodsBloc>().state;
                                        if (methodsState is PaymentMethodsSuccess) {
                                          final selectedMethod = methodsState.methods.firstWhere(
                                            (m) => m.type == formState.method,
                                            orElse: () => methodsState.methods.first,
                                          );
                                          _createPayment(context, selectedMethod, formState.sum, formState.periud);
                                        }
                                      }
                                    : null,
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
