import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/auth/code_validation_cubit.dart';
import 'package:bf_azim/bloc/auth/resend_timer_cubit.dart';
import 'package:bf_azim/bloc/auth/send_code_bloc/send_code_bloc.dart';
import 'package:bf_azim/bloc/auth/success_theme_cubit.dart';
import 'package:bf_azim/bloc/auth/verify_code_bloc/verify_code_bloc.dart';
import 'package:bf_azim/main.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/services/firebase_messaging_service.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/bars/navigation_bar.dart';
import 'package:bf_azim/ui/widgets/buttons/widget_button.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/function.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class AuthCodeScreen extends StatefulWidget {
  final String phone;
  const AuthCodeScreen({super.key, required this.phone});

  @override
  State<AuthCodeScreen> createState() => _AuthCodeScreenState();
}

class _AuthCodeScreenState extends State<AuthCodeScreen> {
  final TextEditingController pinController = TextEditingController();
  static const int _codeLength = 4;

  PinTheme _buildDefaultPinTheme() {
    return PinTheme(
      width: 56.w,
      height: 56.h,
      textStyle: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600, color: AppColors.blackColor),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey00Color.withValues(alpha: 0.1)),
      ),
    );
  }

  PinTheme _buildSuccessPinTheme(PinTheme defaultTheme) {
    return defaultTheme.copyWith(
      decoration: defaultTheme.decoration?.copyWith(
        border: Border.all(color: AppColors.blueColor),
        color: AppColors.greenColor.withValues(alpha: 0.1),
      ),
    );
  }

  PinTheme _buildErrorPinTheme(PinTheme defaultTheme) {
    return defaultTheme.copyWith(
      decoration: defaultTheme.decoration?.copyWith(
        border: Border.all(color: AppColors.redDDColor),
        color: AppColors.redE7Color.withValues(alpha: 0.1),
      ),
    );
  }

  PinTheme _getCurrentPinTheme(bool hasError, bool showSuccessTheme, PinTheme defaultTheme) {
    if (hasError) {
      return _buildErrorPinTheme(defaultTheme);
    }
    if (showSuccessTheme) {
      return _buildSuccessPinTheme(defaultTheme);
    }
    return defaultTheme;
  }

  @override
  void dispose() {
    pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String formattedPhone = formatPhoneForDisplay(widget.phone);
    final defaultPinTheme = _buildDefaultPinTheme();

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ResendTimerCubit()),
        BlocProvider(create: (context) => CodeValidationCubit()),
        BlocProvider(create: (context) => SuccessThemeCubit()),
        BlocProvider(create: (context) => VerifyCodeBloc()),
        BlocProvider(create: (context) => SendCodeBloc()),
      ],
      child: BlocListener<VerifyCodeBloc, VerifyCodeState>(
        listener: (context, state) {
          if (state is VerifyCodeSuccess) {
            context.read<SuccessThemeCubit>().showSuccess();
            // Отправляем FCM токен на сервер после успешной авторизации
            FirebaseMessagingService().sendTokenToServer();
            tabsRouter.setActiveIndex(3);
            Future.delayed(const Duration(milliseconds: 500), () {
              if (context.mounted) {
                phone = widget.phone;
                context.router.replaceAll([CustomBottomBarRoute()]);
              }
            });
          } else if (state is VerifyCodeError) {
            context.read<CodeValidationCubit>().setError();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: AppColors.redDDColor, duration: const Duration(seconds: 3)),
            );
          }
        },
        child: BlocBuilder<ResendTimerCubit, int>(
          builder: (context, secondsRemaining) {
            return BlocBuilder<CodeValidationCubit, bool>(
              builder: (context, hasError) {
                return BlocBuilder<SuccessThemeCubit, bool>(
                  builder: (context, showSuccessTheme) {
                    final currentPinTheme = _getCurrentPinTheme(hasError, showSuccessTheme, defaultPinTheme);

                    return Scaffold(
                      backgroundColor: AppColors.backgroundColor,
                      body: SafeArea(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Column(
                            children: [
                              SizedBox(height: 96.h),
                              Text(
                                'Введите код из SMS',
                                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20.sp, color: AppColors.blackColor),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                'Отправили на $formattedPhone',
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.sp,
                                  color: AppColors.blackColor.withValues(alpha: 0.5),
                                ),
                              ),
                              SizedBox(height: 32.h),
                              BlocBuilder<VerifyCodeBloc, VerifyCodeState>(
                                builder: (context, verifyState) {
                                  final isLoading = verifyState is VerifyCodeLoading;
                                  return Center(
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        Pinput(
                                          length: _codeLength,
                                          controller: pinController,
                                          defaultPinTheme: currentPinTheme,
                                          showCursor: !isLoading,
                                          enabled: !isLoading,
                                          onChanged: (value) {
                                            context.read<CodeValidationCubit>().onPinChanged(value);
                                            // Сбрасываем ошибку при изменении кода
                                            if (value.length < _codeLength) {
                                              context.read<CodeValidationCubit>().clearError();
                                            }
                                          },
                                          onCompleted: (pin) {
                                            // Очищаем телефон от всех символов, оставляем только цифры
                                            final cleanPhone = cleanPhoneNumber(widget.phone);
                                            // Отправляем код на верификацию
                                            context.read<VerifyCodeBloc>().add(VerifyCodeRequested(telephone: cleanPhone, code: pin));
                                          },
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                              Spacer(),
                              BlocBuilder<VerifyCodeBloc, VerifyCodeState>(
                                builder: (context, verifyState) {
                                  final isLoading = verifyState is VerifyCodeLoading;
                                  if (isLoading) {
                                    return SizedBox(
                                      width: 20.w,
                                      height: 20.h,
                                      child: AdaptiveLoadingIndicator(size: 20, strokeWidth: 2, color: AppColors.blueColor),
                                    );
                                  } else {
                                    return SizedBox();
                                  }
                                },
                              ),
                              const Spacer(),
                              BlocBuilder<SendCodeBloc, SendCodeState>(
                                builder: (context, sendCodeState) {
                                  final isLoading = sendCodeState is SendCodeLoading;
                                  return WidgetButton(
                                    onPressed: (secondsRemaining > 0 || isLoading)
                                        ? null
                                        : () {
                                            final cleanPhone = cleanPhoneNumber(widget.phone);
                                            context.read<SendCodeBloc>().add(SendCodeRequested(cleanPhone));
                                            context.read<ResendTimerCubit>().reset();
                                            context.read<CodeValidationCubit>().clearError();
                                            context.read<SuccessThemeCubit>().hide();
                                            pinController.clear();
                                          },
                                    color: secondsRemaining > 0 ? AppColors.backgroundColor : AppColors.whiteColor,
                                    height: 56.h,
                                    child: isLoading
                                        ? SizedBox(
                                            width: 20.w,
                                            height: 20.h,
                                            child: AdaptiveLoadingIndicator(size: 20, strokeWidth: 2, color: AppColors.blackColor),
                                          )
                                        : Text(
                                            secondsRemaining > 0
                                                ? 'Отправить код повторно ($secondsRemaining сек)'
                                                : 'Отправить код повторно',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 16.sp,
                                              color: secondsRemaining > 0
                                                  ? AppColors.blackColor.withValues(alpha: 0.5)
                                                  : AppColors.blackColor,
                                            ),
                                          ),
                                  );
                                },
                              ),
                              SizedBox(height: 8.h),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
