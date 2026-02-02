import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CenterText extends StatelessWidget {
  final String name;
  final String title;

  const CenterText({super.key, required this.name, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            name,
            style: TextStyle(color: AppColors.grey50Color, fontSize: 16.sp, fontWeight: FontWeight.w600, height: 1.50),
          ),
          SizedBox(height: 6.h),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.grey50Color.withValues(alpha: 0.5),
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              height: 1.29,
            ),
          ),
        ],
      ),
    );
  }
}
