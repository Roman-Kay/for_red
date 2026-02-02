import 'package:bf_azim/ui/widgets/buttons/form_for_button.dart';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CloseSmallButton extends StatelessWidget {
  final Function()? onPressed;
  const CloseSmallButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SvgPicture.asset(AppSvg.closeSmall, height: 24.h),
        FormForButton(
          onPressed: onPressed,
          borderRadius: BorderRadiusGeometry.circular(100.r),
          child: SizedBox(height: 24.h, width: 24.h),
        ),
      ],
    );
  }
}
