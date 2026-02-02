import 'package:bf_azim/ui/widgets/buttons/form_for_button.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChooseSubcribeButton extends StatelessWidget {
  final bool isChoose;
  final String text;
  final Function()? onPressed;

  const ChooseSubcribeButton({super.key, required this.isChoose, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 100),
      decoration: BoxDecoration(color: isChoose ? AppColors.blueColor : AppColors.greyF0Color, borderRadius: BorderRadius.circular(100)),
      child: FormForButton(
        borderRadius: BorderRadius.circular(100),
        onPressed: onPressed,
        foregroundWhite: isChoose,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Text(
            text,
            style: TextStyle(
              color: isChoose ? AppColors.whiteColor : AppColors.blackColor,
              fontSize: 16.h,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.08,
              height: 1,
            ),
          ),
        ),
      ),
    );
  }
}
