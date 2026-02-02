import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/buttons/widget_button.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PaymentMethodButton extends StatelessWidget {
  final Function()? onPressed;
  final String? title;
  final String text;
  final String image;
  final double heightImage;
  final bool isChoose;
  final bool white;
  final bool isLoading;

  const PaymentMethodButton({
    super.key,
    this.onPressed,
    this.title,
    required this.text,
    required this.image,
    required this.heightImage,
    this.isChoose = false,
    this.white = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return WidgetButton(
      color: isChoose
          ? AppColors.blueColor
          : white
          ? AppColors.whiteColor
          : AppColors.greyF0Color,
      foregroundWhite: isChoose,

      onPressed: onPressed,
      height: 56.h,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          children: [
            Image.asset(image, height: heightImage),
            SizedBox(width: 8.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (title != null)
                  Text(
                    title!,
                    style: TextStyle(
                      color: (isChoose ? AppColors.whiteColor : AppColors.blackColor).withValues(alpha: 0.3) /* ColorText-Black */,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                Text(
                  text,
                  style: TextStyle(
                    color: isChoose ? AppColors.whiteColor : AppColors.blackColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            Spacer(),
            if (isLoading)
              SizedBox(
                width: 24.h,
                height: 24.h,
                child: AdaptiveLoadingIndicator(
                  size: 24,
                  strokeWidth: 2,
                  color: isChoose ? AppColors.whiteColor : AppColors.blackColor,
                ),
              )
            else ...[
              if (isChoose) SvgPicture.asset(AppSvg.check, height: 24.h),
              if (white != true) Transform.flip(flipX: true, child: SvgPicture.asset(AppSvg.arrow, height: 24.h)),
            ],
          ],
        ),
      ),
    );
  }
}
