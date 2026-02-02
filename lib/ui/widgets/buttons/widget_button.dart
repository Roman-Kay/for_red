import 'package:bf_azim/ui/widgets/buttons/form_for_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WidgetButton extends StatelessWidget {
  final Function()? onPressed;
  final bool? foregroundWhite;
  final Color? color;
  final Gradient? gradient;
  final BorderRadiusGeometry? borderRadius;
  final double? width;
  final double? height;
  final Widget? child;

  const WidgetButton({
    super.key,
    this.color,
    this.gradient,
    this.borderRadius,
    this.height,
    this.width,
    this.child,
    this.onPressed,
    this.foregroundWhite,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 100),
      width: width ?? double.infinity,
      height: height ?? 44.h,
      decoration: BoxDecoration(color: color, gradient: gradient, borderRadius: borderRadius ?? BorderRadius.circular(16.r)),
      child: FormForButton(
        onPressed: onPressed,
        borderRadius: borderRadius ?? BorderRadius.circular(16.r),
        foregroundWhite: foregroundWhite,
        child: child,
      ),
    );
  }
}
