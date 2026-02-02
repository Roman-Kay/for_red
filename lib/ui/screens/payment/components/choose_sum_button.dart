import 'package:bf_azim/ui/widgets/buttons/form_for_button.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChooseSumButton extends StatelessWidget {
  final String text;
  final double? width;
  final bool isChoose;
  final Function()? onPressed;
  const ChooseSumButton({super.key, required this.text, this.width, required this.isChoose, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 100),
      height: 40.h,
      width: width ?? double.maxFinite,
      decoration: BoxDecoration(color: isChoose ? AppColors.blueColor : AppColors.greyF0Color, borderRadius: BorderRadius.circular(8.r)),
      child: FormForButton(
        onPressed: onPressed,
        borderRadius: BorderRadiusGeometry.circular(8.r),
        child: Text(
          text,
          style: TextStyle(
            color: isChoose ? AppColors.whiteColor : AppColors.blackColor,
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            height: 1,
          ),
        ),
      ),
    );
  }
}
