import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/ui/widgets/buttons/circle_button.dart';
import 'package:bf_azim/ui/widgets/containers/custom_container.dart';
import 'package:bf_azim/ui/widgets/network_circle_avatar.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/images.dart';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileInfoAchivamentDialog extends StatelessWidget {
  final AchievementItem achievement;
  const ProfileInfoAchivamentDialog({super.key, required this.achievement});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: CustomContainer(
          shadow: false,
          height: 370.h,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: CircleButton(svg: AppSvg.close, onPressed: () => context.pop()),
                ),
                SizedBox(height: 8.h),
                Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (achievement.unlockedAt == null) Image.asset(AppImages.lock, height: 36.h),
                      Opacity(
                        opacity: (achievement.unlockedAt != null) ? 1 : 0.3,
                        child: NetworkCircleAvatar(imageUrl: achievement.imageUrl, radius: 50.r, backgroundColor: AppColors.greyF0Color),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24.h),
                Text(
                  achievement.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.blackColor, fontSize: 24.sp, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 24.h),
                Text(
                  achievement.description,
                  textAlign: TextAlign.center,

                  style: TextStyle(color: AppColors.blackColor, fontSize: 16.sp, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
