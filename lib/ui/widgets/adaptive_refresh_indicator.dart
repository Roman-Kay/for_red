import 'dart:io';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Адаптивный RefreshIndicator
/// На обеих платформах использует стандартный RefreshIndicator
/// RefreshIndicator автоматически адаптируется к стилю платформы
class AdaptiveRefreshIndicator extends StatelessWidget {
  final Widget child;
  final Future<void> Function() onRefresh;
  final Color? color;
  final Color? backgroundColor;

  const AdaptiveRefreshIndicator({super.key, required this.child, required this.onRefresh, this.color, this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator.adaptive(onRefresh: onRefresh, color: AppColors.blackColor, backgroundColor: backgroundColor, child: child);
  }
}
