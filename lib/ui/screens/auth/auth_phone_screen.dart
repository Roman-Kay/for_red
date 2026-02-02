import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/auth/send_code_bloc/send_code_bloc.dart';
import 'package:bf_azim/bloc/auth/check_phone_number.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/ui/screens/auth/components/user_agreement_text.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/bars/navigation_bar.dart';
import 'package:bf_azim/ui/widgets/buttons/widget_button.dart';
import 'package:bf_azim/ui/widgets/text_field/custom_text_field.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/function.dart';
import 'package:bf_azim/utils/mask_formatters.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class AuthPhoneScreen extends StatelessWidget {
  AuthPhoneScreen({super.key});
  final TextEditingController textEditingController = TextEditingController();

  String _extractPhoneNumber(String maskedPhone) {
    final digitsOnly = cleanPhoneNumber(maskedPhone);
    // Если номер не начинается с 7 или 8, добавляем 7
    if (digitsOnly.isEmpty) return '';
    if (digitsOnly.startsWith('7')) {
      return digitsOnly;
    } else if (digitsOnly.startsWith('8')) {
      return '7${digitsOnly.substring(1)}';
    } else {
      return '7$digitsOnly';
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CheckPhoneNumber()),
        BlocProvider(create: (context) => SendCodeBloc()),
      ],
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: BlocBuilder<CheckPhoneNumber, bool>(
              builder: (context, isPhoneComplete) {
                return Column(
                  children: [
                    SizedBox(height: 96.h),
                    Text(
                      'Введите номер телефона',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20.sp, color: AppColors.blackColor),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'На него придет код подтверждения',
                      style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14.sp, color: AppColors.blackColor.withValues(alpha: 0.5)),
                    ),
                    SizedBox(height: 16.h),
                    CustomTextField(
                      focusNode: FocusNode(),
                      controller: textEditingController,
                      bigContentPadding: true,
                      smallPadingPrefixIcon: true,
                      prefixIcon: Text(
                        '+7',
                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp, color: AppColors.blackColor, height: 1),
                      ),
                      inputFormatters: [PhoneMaskFormatter()],
                      keyboardType: TextInputType.phone,
                      onChanged: (value) {
                        final bool isComplete = PhoneMaskFormatter.isComplete(value);
                        context.read<CheckPhoneNumber>().updatePhone(isComplete);
                      },
                    ),
                    SizedBox(height: 16.h),
                    UserAgreementText(),
                    Spacer(),
                    BlocConsumer<SendCodeBloc, SendCodeState>(
                      listener: (context, state) {
                        if (state is SendCodeSuccess) {
                          final phoneNumber = '+7 ${textEditingController.text}';
                          context.router.push(AuthCodeRoute(phone: phoneNumber));
                        } else if (state is SendCodeError) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(state.message),
                              backgroundColor: AppColors.redDDColor,
                              duration: const Duration(seconds: 4),
                            ),
                          );
                        }
                      },
                      builder: (context, sendCodeState) {
                        final isLoading = sendCodeState is SendCodeLoading;
                        return WidgetButton(
                          onPressed: (isPhoneComplete && !isLoading)
                              ? () {
                                  tabsRouter.setActiveIndex(0);
                                  final phoneNumber = _extractPhoneNumber(textEditingController.text);
                                  context.read<SendCodeBloc>().add(SendCodeRequested(phoneNumber));
                                }
                              : null,
                          foregroundWhite: true,
                          color: (isPhoneComplete && !isLoading) ? null : AppColors.greyD8Color,
                          gradient: (isPhoneComplete && !isLoading) ? AppColors.blueGradient : null,
                          height: 56.h,
                          child: isLoading
                              ? SizedBox(
                                  height: 20.h,
                                  width: 20.w,
                                  child: AdaptiveLoadingIndicator(
                                    size: 20,
                                    strokeWidth: 2,
                                    color: AppColors.whiteColor,
                                  ),
                                )
                              : Text(
                                  'Получить код',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16.sp,
                                    color: (isPhoneComplete && !isLoading)
                                        ? AppColors.whiteColor
                                        : AppColors.blackColor.withValues(alpha: 0.5),
                                  ),
                                ),
                        );
                      },
                    ),
                    SizedBox(height: 8.h),

                    WidgetButton(
                      onPressed: () {
                        context.router.replaceAll([CustomBottomBarRoute()]);
                      },
                      color: AppColors.backgroundColor,
                      height: 56.h,
                      child: Text(
                        'Прекратить авторизацию',
                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp, color: AppColors.blackColor),
                      ),
                    ),
                    SizedBox(height: 8.h),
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
