import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/main.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

late TabsRouter tabsRouter;

@RoutePage()
class CustomBottomBarPage extends StatelessWidget {
  const CustomBottomBarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: AutoTabsScaffold(
        resizeToAvoidBottomInset: false,
        routes: [FundraisingListRoute(active: true), FundraisingListRoute(active: false), HelpMainRoute(), ProfileMainRoute()],
        bottomNavigationBuilder: (_, t) {
          tabsRouter = t;
          return _CustomBottomNavigationBar(currentIndex: tabsRouter.activeIndex, onTap: (index) => tabsRouter.setActiveIndex(index));
        },
      ),
    );
  }
}

class _CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _CustomBottomNavigationBar({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      decoration: const BoxDecoration(color: AppColors.whiteColor),
      child: SizedBox(
        height: 67.h,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _NavItem(
                svg: AppSvg.fundraising,
                svgActive: AppSvg.fundraisingActive,
                label: 'Сборы',
                isActive: currentIndex == 0,
                onTap: () => onTap(0),
              ),
              _NavItem(
                svg: AppSvg.done,
                svgActive: AppSvg.doneActive,
                label: 'Завершенные',
                isActive: currentIndex == 1,
                onTap: () => onTap(1),
              ),
              _NavItem(
                svg: AppSvg.help,
                svgActive: AppSvg.helpActive,
                label: 'Помощь',
                isActive: currentIndex == 2,
                onTap: () {
                  if (phone == '') {
                    context.router.push(AuthPhoneRoute());
                  } else {
                    onTap(2);
                  }
                },
              ),
              _NavItem(
                svg: AppSvg.profile,
                svgActive: AppSvg.profileActive,
                label: 'Профиль',
                isActive: currentIndex == 3,
                onTap: () {
                  onTap(3);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String svg;
  final String svgActive;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({required this.svg, required this.svgActive, required this.label, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final Color color = isActive ? AppColors.blueColor : AppColors.grey50Color;
    final String finalSvg = isActive ? svgActive : svg;

    return SizedBox(
      height: 44.h,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(finalSvg, height: 24.h),
            SizedBox(height: 2.h),
            Text(
              label,
              style: TextStyle(color: color, fontSize: 14.sp, fontWeight: FontWeight.w500, height: 16 / 14),
            ),
          ],
        ),
      ),
    );
  }
}
