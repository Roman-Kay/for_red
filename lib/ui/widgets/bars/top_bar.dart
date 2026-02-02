import 'package:bf_azim/ui/widgets/buttons/circle_button.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopBar extends StatelessWidget {
  final bool? bigLabel;
  final bool? removePading;

  final String label;

  const TopBar({super.key, this.bigLabel, required this.label, this.removePading});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: removePading == true ? 0 : 16.w),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: CircleButton(onPressed: () => Navigator.pop(context), svg: AppSvg.arrow),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: bigLabel == true ? 24.sp : 20.sp, color: AppColors.blackColor),
          ),
        ],
      ),
    );
  }
}
