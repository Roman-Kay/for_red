import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showTopPush(BuildContext context) {
  final overlay = Overlay.of(context);

  late OverlayEntry entry;

  entry = OverlayEntry(
    builder: (context) => Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(child: TopPushNotification(onHide: () => entry.remove())),
    ),
  );

  overlay.insert(entry);
}

class TopPushNotification extends StatefulWidget {
  final Duration duration;
  final VoidCallback onHide;

  const TopPushNotification({super.key, required this.onHide, this.duration = const Duration(milliseconds: 350)});

  @override
  State<TopPushNotification> createState() => _TopPushNotificationState();
}

class _TopPushNotificationState extends State<TopPushNotification> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, -1),
      end: const Offset(0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    // 1) Появление
    _controller.forward();

    // 2) Ждём 3 секунды
    Future.delayed(const Duration(seconds: 3), () async {
      // 3) Обратная анимация
      await _controller.reverse();

      // 4) Удаляем оверлей
      widget.onHide();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _offsetAnimation,
      child: Material(
        color: Colors.transparent,
        child: Container(
          margin: EdgeInsets.only(top: 18.h, left: 16.w, right: 16.w),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: AppColors.blackColor.withValues(alpha: 0.01), blurRadius: 16, offset: Offset(0, 3))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Вы не авторизованы',
                style: TextStyle(color: AppColors.blackColor, fontSize: 16.sp, fontFamily: 'Inter', fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 4.h),
              Text(
                'Ваши пожертвования не будут сохраняться и отображаться в профиле',
                style: TextStyle(color: AppColors.blackColor, fontSize: 14.sp, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
