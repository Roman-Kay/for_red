import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProssentContainer extends StatelessWidget {
  final double prossent;
  const ProssentContainer({super.key, required this.prossent});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 10.h,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(100.r), color: AppColors.greyE3Color),
      child: LayoutBuilder(
        builder: (context, contstains) {
          final double maxWidth = contstains.maxWidth;
          return Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: maxWidth * prossent,
              height: 10.h,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(100.r), gradient: AppColors.blueGradient),
            ),
          );
        },
      ),
    );
  }
}
