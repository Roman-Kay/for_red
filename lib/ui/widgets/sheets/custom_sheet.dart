import 'package:bf_azim/ui/widgets/bars/top_bar.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar_row.dart';
import 'package:bf_azim/ui/widgets/buttons/circle_button.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

showCustomSheet({
  required final BuildContext context,
  required final Widget child,
  final String? label,
  Function(dynamic)? onValue,
  final bool? avoidBottomInsent,
  final bool? arrowVersion,
  final Color? color,
}) {
  showModalBottomSheet(
    useSafeArea: true,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24.h))),
    context: context,
    builder: (context) => CustomSheet(
      label: label ?? '',
      color: color ?? AppColors.backgroundColor,
      avoidBottomInsent: avoidBottomInsent,
      arrowVersion: arrowVersion,
      child: child,
    ),
  ).then(onValue ?? (r) {});
}

class CustomSheet extends StatelessWidget {
  final String label;
  final Widget child;
  final Color color;
  final bool? avoidBottomInsent;
  final bool? arrowVersion;

  const CustomSheet({super.key, required this.child, required this.label, required this.color, this.avoidBottomInsent, this.arrowVersion});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: avoidBottomInsent == true ? EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom) : null,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.h)),
        color: color,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 24.h),
          if (arrowVersion == true)
            TopBar(label: label, bigLabel: true)
          else
            TopBarRow(
              label: label,
              circleButton: CircleButton(onPressed: () => Navigator.pop(context), svg: AppSvg.close),
            ),
          child,
        ],
      ),
    );
  }
}
