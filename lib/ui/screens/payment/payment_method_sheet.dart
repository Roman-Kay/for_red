import 'package:bf_azim/bloc/payment/payment_bloc/payment_bloc.dart';
import 'package:bf_azim/bloc/payment/payment_methods_bloc/payment_methods_bloc.dart';
import 'package:bf_azim/main.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/ui/screens/payment/components/payment_method_button.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/buttons/bool_button.dart';
import 'package:bf_azim/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class PaymentMethodSheet extends StatefulWidget {
  final int collectionId;
  final int amount;
  final String? collectionTitle;

  const PaymentMethodSheet({super.key, required this.collectionId, required this.amount, this.collectionTitle});

  @override
  State<PaymentMethodSheet> createState() => _PaymentMethodSheetState();
}

class _PaymentMethodSheetState extends State<PaymentMethodSheet> {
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

  Future<void> _createPayment(BuildContext context, PaymentMethod method) async {
    print('Creating payment: collectionId=${widget.collectionId}, amount=${widget.amount}, type=${method.type}');
    final paymentBloc = context.read<PaymentBloc>();

    // Используем универсальную ссылку для возврата в приложение на экран успешной оплаты
    // Формат: https://bf-azim.ru/share/payment/{collectionId}
    final returnUrl = 'https://bf-azim.ru/share/payment/${widget.collectionId}';

    final request = PaymentRequest(
      amount: widget.amount,
      donationType: 'needHelp',
      collectionId: widget.collectionId,
      paymentMethodType: method.type,
      returnUrl: returnUrl,
      comment: widget.collectionTitle ?? '', // Название сбора в комментарии
      savePaymentMethod: null, // Не отправляем
    );

    paymentBloc.add(PaymentRequested(request: request));
  }

  Future<void> _launchPaymentUrl(BuildContext context, String url) async {
    try {
      print('Attempting to launch URL: $url');
      final uri = Uri.parse(url);
      print('Parsed URI: $uri');

      // Для HTTPS/HTTP ссылок можно сразу вызывать launchUrl без проверки canLaunchUrl
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      print('launchUrl result: $launched');

      if (!launched) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Не удалось открыть ссылку'), backgroundColor: Colors.red));
      }
    } catch (e, stackTrace) {
      print('Error launching URL: $e');
      print('Stack trace: $stackTrace');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Ошибка при открытии ссылки: $e'), backgroundColor: Colors.red));
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => PaymentMethodsBloc()..add(const PaymentMethodsRequested())),
        BlocProvider(create: (context) => PaymentBloc()),
      ],
      child: BlocListener<PaymentBloc, PaymentState>(
        listener: (context, state) {
          if (state is PaymentSuccess) {
            print('PaymentSuccess: paymentUrl = ${state.response.paymentUrl}, paymentId = ${state.response.paymentId}');
            setState(() {
              _paymentId = state.response.paymentId;
            });
            if (state.response.paymentUrl != null && state.response.paymentUrl!.isNotEmpty) {
              _launchPaymentUrl(context, state.response.paymentUrl!);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('URL оплаты не получен'), backgroundColor: Colors.red));
            }
          } else if (state is PaymentError) {
            print('PaymentError: ${state.message}');
            // Обновляем состояние для отображения ошибки
            setState(() {});
          } else if (state is PaymentStatusCheckSuccess) {
            print('PaymentStatusCheckSuccess: paid = ${state.response.paid}, code = ${state.response.code}');
            print('PaymentStatusCheckSuccess full response: ${state.response.toJson()}');
            if (state.response.paid == true) {
              print('Payment is paid, navigating to success screen');
              // Переходим на экран успешной оплаты без закрытия bottom sheet
              try {
                // Используем глобальный роутер из main.dart
                print('Navigating to PaymentSuccessRoute using global router');
                router.push(const PaymentSuccessRoute());
                print('Navigation completed');
              } catch (e, stackTrace) {
                print('Error navigating to success screen: $e');
                print('StackTrace: $stackTrace');
                // Fallback: пробуем через путь
                try {
                  router.pushNamed('/payment_success_screen');
                  print('Navigation via path completed');
                } catch (e2) {
                  print('Navigation via path also failed: $e2');
                }
              }
            } else {
              print('Payment is not paid yet, paid = ${state.response.paid}');
            }
          } else if (state is PaymentStatusCheckError) {
            print('PaymentStatusCheckError: ${state.message}');
            // Ошибка проверки статуса - можно показать сообщение или оставить как есть
          }
        },
        child: BlocBuilder<PaymentMethodsBloc, PaymentMethodsState>(
          builder: (context, state) {
            if (state is PaymentMethodsLoading) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: SafeArea(child: const Center(child: AdaptiveLoadingIndicator())),
              );
            }

            if (state is PaymentMethodsError) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: SafeArea(child: Center(child: Text('Ошибка загрузки методов оплаты'))),
              );
            }

            if (state is PaymentMethodsSuccess) {
              return BlocBuilder<PaymentBloc, PaymentState>(
                builder: (context, paymentState) {
                  // Если идет загрузка платежа, показываем индикатор вместо списка
                  if (paymentState is PaymentLoading) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: SafeArea(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: 24.h),
                              const AdaptiveLoadingIndicator(),
                              SizedBox(height: 16.h),
                              Text('Создание платежа...', style: TextStyle(fontSize: 16.sp)),
                            ],
                          ),
                        ),
                      ),
                    );
                  }

                  // Если ошибка, показываем текст ошибки вместо списка методов
                  if (paymentState is PaymentError) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: SafeArea(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: 24.h),
                              Text(
                                'Ошибка! Попробуйте позже',
                                style: TextStyle(fontSize: 16.sp, color: Colors.red),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 32.h),
                            ],
                          ),
                        ),
                      ),
                    );
                  }

                  // Если не загрузка и не ошибка, показываем список методов
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: SafeArea(
                      child: Column(
                        children: [
                          SizedBox(height: 24.h),
                          ...state.methods.map((method) {
                            String? title;
                            String text;

                            if (method.type == 'sbp') {
                              text = method.title;
                              title = null;
                            } else {
                              if (method.last4 != null) {
                                text = method.last4!;
                                title = method.title;
                              } else {
                                text = method.title;
                                title = null;
                              }
                            }

                            return Padding(
                              padding: EdgeInsets.only(bottom: 8.h),
                              child: PaymentMethodButton(
                                onPressed: () => _createPayment(context, method),
                                image: _getImageForType(method.type),
                                heightImage: _getImageHeightForType(method.type),
                                title: title,
                                text: text,
                                isLoading: false,
                              ),
                            );
                          }),
                          if (_paymentId != null) ...[
                            SizedBox(height: 16.h),
                            BlocBuilder<PaymentBloc, PaymentState>(
                              builder: (context, paymentState) {
                                final isChecking = paymentState is PaymentStatusChecking;
                                return BoolButton(
                                  text: isChecking ? 'Проверка...' : 'Проверить оплату',
                                  canTap: !isChecking,
                                  onPressed: isChecking
                                      ? null
                                      : () {
                                          context.read<PaymentBloc>().add(PaymentStatusCheckRequested(paymentId: _paymentId!));
                                        },
                                );
                              },
                            ),
                          ],
                          SizedBox(height: 64.h),
                        ],
                      ),
                    ),
                  );
                },
              );
            }

            return SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
