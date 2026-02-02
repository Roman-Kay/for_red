import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PeopleContainer extends StatelessWidget {
  final int peopleHelp;
  const PeopleContainer({super.key, required this.peopleHelp});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32.h,
      decoration: BoxDecoration(color: AppColors.whiteColor, borderRadius: BorderRadius.circular(100.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Row(
          children: [
            SvgPicture.asset(AppSvg.people, height: 16.h),
            SizedBox(width: 4.w),
            Text(
              peopleHelp.toString(),
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, color: AppColors.blueColor),
            ),
          ],
        ),
      ),
    );
  }
}
