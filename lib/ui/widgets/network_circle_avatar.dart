import 'package:flutter/material.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/utils/colors.dart';

class NetworkCircleAvatar extends StatelessWidget {
  final String imageUrl;
  final double radius;
  final Color? backgroundColor;
  final Widget? placeholder;
  final Widget? errorWidget;

  const NetworkCircleAvatar({
    super.key,
    required this.imageUrl,
    required this.radius,
    this.backgroundColor,
    this.placeholder,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Container(
        width: radius * 2,
        height: radius * 2,
        color: backgroundColor ?? AppColors.greyF0Color,
        child: imageUrl.isEmpty
            ? (errorWidget ?? Container())
            : Image.network(
                imageUrl,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: radius * 2,
                    height: radius * 2,
                    color: backgroundColor ?? AppColors.greyF0Color,
                    child: Center(
                      child: AdaptiveLoadingIndicator(
                        size: 20,
                        strokeWidth: 2,
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return errorWidget ?? Container(
                    width: radius * 2,
                    height: radius * 2,
                    color: backgroundColor ?? AppColors.greyF0Color,
                  );
                },
              ),
      ),
    );
  }
}

