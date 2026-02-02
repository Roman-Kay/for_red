import 'dart:math';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AnimatedArrow extends StatefulWidget {
  final bool isOpen;
  const AnimatedArrow({super.key, required this.isOpen});

  @override
  State<AnimatedArrow> createState() => _AnimatedArrowState();
}

class _AnimatedArrowState extends State<AnimatedArrow> with SingleTickerProviderStateMixin {
  // controller анимации
  late final AnimationController controllerArrow = AnimationController(
    vsync: this,
    lowerBound: 0,
    upperBound: 1,
    duration: Duration(milliseconds: 200),
  );

  @override
  void dispose() {
    controllerArrow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isOpen) {
      controllerArrow.forward();
    } else {
      controllerArrow.reverse();
    }
    return AnimatedBuilder(
      animation: controllerArrow,
      builder: (_, child) {
        return Transform.flip(
          child: Transform.rotate(angle: controllerArrow.value * pi + pi / 2, child: child),
        );
      },
      child: SvgPicture.asset(AppSvg.arrow, height: 24.h),
    );
  }
}
