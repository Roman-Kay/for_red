import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/ui/screens/fundraising/components/fundraising_card.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar.dart';
import 'package:bf_azim/ui/widgets/buttons/widget_button.dart';
import 'package:bf_azim/ui/widgets/containers/custom_container.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/html_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class FundraisingInfoScreen extends StatelessWidget {
  final FundraisingItem fundraisingItem;
  final bool active;

  const FundraisingInfoScreen({super.key, required this.fundraisingItem, required this.active});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            SizedBox(height: 16.h),
            TopBar(label: 'Сбор'),
            SizedBox(height: 8.h),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                children: [
                  FundraisingCard(fundraisingItem: fundraisingItem, active: active, notList: true),
                  SizedBox(height: 16.h),
                  CustomContainer(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 16.h),
                          Text(
                            stripHtmlTags(fundraisingItem.description),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp, color: AppColors.blackColor),
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            stripHtmlTags(fundraisingItem.description),
                            style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16.sp, color: AppColors.blackColor),
                          ),
                          SizedBox(height: 16.h),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 108.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
