import 'package:bf_azim/ui/widgets/buttons/form_for_button.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CircleButton extends StatelessWidget {
  final String svg;
  final Function()? onPressed;
  final Color? color;
  final String? image;
  const CircleButton({super.key, required this.svg, this.onPressed, this.color, this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.r,
      width: 44.r,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(100),
        boxShadow: [BoxShadow(color: AppColors.blackColor.withValues(alpha: 0.11), blurRadius: 32)],
      ),
      child: FormForButton(
        borderRadius: BorderRadius.circular(100),
        onPressed: onPressed,
        child: Center(
          child: image != null
              ? Image.asset(image!, height: 24.h)
              : color != null
              ? SvgPicture.asset(svg, height: 24.h, colorFilter: ColorFilter.mode(color!, BlendMode.srcIn))
              : SvgPicture.asset(svg, height: 24.h),
        ),
      ),
    );
  }
}
