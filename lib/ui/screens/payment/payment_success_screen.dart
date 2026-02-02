import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/ui/widgets/buttons/circle_button.dart';
import 'package:bf_azim/ui/widgets/buttons/widget_button.dart';
import 'package:bf_azim/ui/widgets/text/center_text.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({super.key});

  void _navigateToHome(BuildContext context) {
    // Закрываем все модальные окна и bottom sheets
    final navigator = Navigator.of(context, rootNavigator: true);
    while (navigator.canPop()) {
      navigator.pop();
    }
    // Очищаем стек навигации и переходим на главный экран
    context.router.replaceAll([CustomBottomBarRoute()]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: [
                  SizedBox(height: 18.h),
                  Align(
                    alignment: Alignment.centerRight,
                    child: CircleButton(
                      svg: AppSvg.close,
                      onPressed: () {
                        context.router.popUntil((route) => route.settings.name == CustomBottomBarRoute.name);
                      },
                    ),
                  ),
                  Spacer(),
                  CenterText(name: 'Успешно', title: 'Оплата проведена, спасибо за помощь нуждающемся'),
                  Spacer(),

                  WidgetButton(
                    height: 56.h,
                    onPressed: () {
                      context.router.popUntil((route) => route.settings.name == CustomBottomBarRoute.name);
                    },
                    color: AppColors.whiteColor,
                    child: Text(
                      'Главная',
                      style: TextStyle(color: AppColors.blackColor, fontSize: 16.sp, fontWeight: FontWeight.w500),
                    ),
                  ),
                  SizedBox(height: 16.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
