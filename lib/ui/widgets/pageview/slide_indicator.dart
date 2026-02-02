import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SlideIndicator extends StatelessWidget {
  final int length;
  final int activeIndex;

  const SlideIndicator({super.key, required this.length, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 4.w,
      children: List.generate(
        length == 1 ? 0 : length,
        (int index) => CircleAvatar(
          radius: (3.5).r,
          backgroundColor: activeIndex == index ? AppColors.whiteColor : AppColors.whiteColor.withValues(alpha: 0.5),
        ),
      ),
    );
  }
}
