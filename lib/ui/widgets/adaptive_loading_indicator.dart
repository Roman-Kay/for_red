import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Адаптивный индикатор загрузки
/// На iOS использует CupertinoActivityIndicator
/// На Android использует CircularProgressIndicator
class AdaptiveLoadingIndicator extends StatelessWidget {
  final double? size;
  final Color? color;
  final double? strokeWidth;
  final double? value;

  const AdaptiveLoadingIndicator({
    super.key,
    this.size,
    this.color,
    this.strokeWidth,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoActivityIndicator(
        radius: size != null ? (size! / 2) : 10.0,
        color: color,
      );
    } else {
      return CircularProgressIndicator(
        value: value,
        strokeWidth: strokeWidth ?? 4.0,
        valueColor: color != null ? AlwaysStoppedAnimation<Color>(color!) : null,
      );
    }
  }
}

