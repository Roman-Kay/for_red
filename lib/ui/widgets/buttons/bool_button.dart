import 'package:bf_azim/ui/widgets/buttons/widget_button.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BoolButton extends StatelessWidget {
  final String text;
  final bool canTap;
  final Function()? onPressed;

  const BoolButton({super.key, required this.text, required this.canTap, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return WidgetButton(
      onPressed: canTap ? onPressed : null,
      color: canTap ? null : AppColors.greyD8Color,
      gradient: canTap ? AppColors.blueGradient : null,
      foregroundWhite: canTap,
      height: 56.h,
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16.sp,
          color: canTap ? AppColors.whiteColor : AppColors.blackColor.withValues(alpha: 0.5),
        ),
      ),
    );
  }
}
