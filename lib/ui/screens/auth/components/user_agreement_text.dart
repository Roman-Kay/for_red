import 'package:bf_azim/ui/widgets/buttons/form_for_button.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserAgreementText extends StatelessWidget {
  const UserAgreementText({super.key});

  @override
  Widget build(BuildContext context) {
    return FormForButton(
      onPressed: () {},
      borderRadius: BorderRadiusGeometry.circular(4.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: <TextSpan>[
              TextSpan(
                text: 'Нажимая на кнопку, Вы соглашаетесь\n',
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, color: AppColors.blackColor.withValues(alpha: 0.5)),
              ),
              TextSpan(
                text: 'с ',
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, color: AppColors.blackColor),
              ),
              TextSpan(
                text: 'пользовательским соглашением',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  color: AppColors.blackColor,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.blackColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
