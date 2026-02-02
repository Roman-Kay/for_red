import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';

class FormForButton extends StatelessWidget {
  final BorderRadiusGeometry borderRadius;
  final Function()? onPressed;
  final Widget? child;
  final bool? foregroundWhite;
  const FormForButton({super.key, required this.borderRadius, this.onPressed, required this.child, this.foregroundWhite});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: Size.zero,
        padding: EdgeInsets.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        side: BorderSide(width: 0, color: AppColors.transperentColor),
        foregroundColor: foregroundWhite == true ? AppColors.whiteColor : AppColors.blueColor,
        shape: RoundedRectangleBorder(borderRadius: borderRadius),
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
