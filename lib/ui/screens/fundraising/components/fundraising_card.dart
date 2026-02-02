import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/pageview/pageview_image_cubit.dart';
import 'package:bf_azim/main.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/ui/screens/profile/components/top_push_notification.dart';
import 'package:bf_azim/ui/widgets/pageview/image_page_view.dart';
import 'package:bf_azim/ui/screens/fundraising/components/people_container.dart';
import 'package:bf_azim/ui/screens/fundraising/components/prossent_container.dart';
import 'package:bf_azim/ui/widgets/pageview/slide_indicator.dart';
import 'package:bf_azim/ui/screens/fundraising/components/star_button.dart';
import 'package:bf_azim/ui/screens/payment/payment_sum_sheet.dart';
import 'package:bf_azim/ui/widgets/buttons/widget_button.dart';
import 'package:bf_azim/ui/widgets/sheets/custom_sheet.dart';
import 'package:bf_azim/ui/widgets/text/gradient_text.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/html_utils.dart';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_plus/share_plus.dart';

class FundraisingCard extends StatelessWidget {
  final FundraisingItem fundraisingItem;
  final bool active;
  final bool notList;

  const FundraisingCard({super.key, required this.fundraisingItem, required this.active, required this.notList});

  Future<void> _shareFundraising(BuildContext context) async {
    // Используем share_url из API, если доступен, иначе fallback на новый формат /share/collection/{id}
    final shareUrl = fundraisingItem.shareUrl ?? 'https://bf-azim.ru/share/collection/${fundraisingItem.id}';
    final shareText = '${fundraisingItem.title}\n\n$shareUrl';

    await Share.share(shareText, subject: fundraisingItem.title);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PageviewImageCubit(),
      child: ClipRRect(
        clipBehavior: Clip.hardEdge,
        borderRadius: BorderRadiusGeometry.circular(16.r),
        child: GestureDetector(
          onTap: notList == true ? null : () => context.router.push(FundraisingInfoRoute(fundraisingItem: fundraisingItem, active: active)),
          child: Stack(
            children: [
              SizedBox(
                width: double.infinity,
                child: Stack(
                  children: [
                    ImagePageView(imagePaths: fundraisingItem.images, notList: notList),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                      child: Row(
                        children: [
                          PeopleContainer(peopleHelp: fundraisingItem.donorsCount ?? 0),
                          const Spacer(),
                          StarButton(fundraisingItem: fundraisingItem, active: active),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 226.h),
                      child: Column(
                        children: [
                          BlocBuilder<PageviewImageCubit, int>(
                            builder: (context, curruntPage) {
                              final imagePaths = fundraisingItem.images;
                              return SlideIndicator(length: imagePaths.length, activeIndex: curruntPage);
                            },
                          ),
                          SizedBox(height: 8.h),
                          Container(
                            decoration: BoxDecoration(color: AppColors.whiteColor, borderRadius: BorderRadius.circular(16.r)),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 16.h),
                                  if (fundraisingItem.price != null) ...[
                                    Row(
                                      children: [
                                        Text(
                                          '${fundraisingItem.collectedAmount ?? 0}₽',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 20.sp,
                                            color: AppColors.blackColor,
                                            height: 1,
                                          ),
                                        ),
                                        Spacer(),
                                        GradientText(
                                          '${fundraisingItem.price}₽',
                                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20.sp, height: 1),
                                          gradient: AppColors.blueGradient,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8.h),
                                    ProssentContainer(prossent: fundraisingItem.price! / fundraisingItem.price!),
                                  ],
                                  SizedBox(height: 16.h),
                                  Text(
                                    fundraisingItem.title,
                                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp, color: AppColors.blackColor, height: 1),
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    stripHtmlTags(fundraisingItem.description),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14.sp, color: AppColors.blackColor, height: 1),
                                  ),
                                  SizedBox(height: 16.h),
                                  if (active) ...[
                                    WidgetButton(
                                      onPressed: () {
                                        showCustomSheet(
                                          context: context,
                                          label: fundraisingItem.title,
                                          color: AppColors.whiteColor,
                                          avoidBottomInsent: true,
                                          child: PaymentSumSheet(fundraisingItem: fundraisingItem),
                                        );
                                        if (phone == '') showTopPush(context);
                                      },
                                      foregroundWhite: true,
                                      gradient: AppColors.blueGradient,
                                      child: Text(
                                        'Помочь',
                                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp, color: AppColors.whiteColor),
                                      ),
                                    ),
                                    SizedBox(height: 16.h),
                                  ],
                                  WidgetButton(
                                    onPressed: () => _shareFundraising(context),
                                    color: AppColors.greyF0Color,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(AppSvg.share, height: 24.h),
                                        SizedBox(width: 8.w),
                                        Text(
                                          'Поделиться сбором',
                                          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp, color: AppColors.blackColor),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 16.h),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
