import 'package:bf_azim/ui/widgets/buttons/circle_button.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopBarRow extends StatelessWidget {
  final String label;
  final CircleButton? circleButton;

  const TopBarRow({super.key, required this.label, this.circleButton});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          SizedBox(
            width: 270.w,
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 24.sp, color: AppColors.blackColor, height: 1.2),
            ),
          ),
          const Spacer(),
          if (circleButton != null) circleButton!,
        ],
      ),
    );
  }
}
