import 'package:bf_azim/ui/widgets/buttons/form_for_button.dart';
import 'package:bf_azim/ui/widgets/containers/custom_container.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RowContainer extends StatelessWidget {
  final String name;
  final Widget child;
  final Function()? onPressed;
  const RowContainer({super.key, required this.name, required this.child, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: CustomContainer(
        height: 157.h,
        shadow: false,
        child: FormForButton(
          onPressed: onPressed,
          borderRadius: BorderRadius.circular(16.r),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 16.w, top: 16.h, bottom: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp, color: AppColors.blackColor),
                  ),
                  const Spacer(),
                  child,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
