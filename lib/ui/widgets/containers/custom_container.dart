import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomContainer extends StatelessWidget {
  final Widget child;
  final bool? shadow;
  final double? width;
  final double? height;
  final Color? color;
  final Gradient? gradient;

  const CustomContainer({super.key, required this.child, this.shadow, this.width, this.height, this.color, this.gradient});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: color ?? AppColors.whiteColor,
        gradient: gradient,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: shadow == false ? null : [BoxShadow(color: AppColors.blackColor.withValues(alpha: 0.11), blurRadius: 40)],
      ),
      child: child,
    );
  }
}
