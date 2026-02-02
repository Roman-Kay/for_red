import 'package:bf_azim/bloc/pageview/pageview_image_cubit.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/ui/widgets/pageview/image_page_view.dart';
import 'package:bf_azim/ui/widgets/pageview/slide_indicator.dart';
import 'package:bf_azim/ui/widgets/buttons/widget_button.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';

class ProgramCard extends StatelessWidget {
  final ProgramItem programItem;
  const ProgramCard({super.key, required this.programItem});

  List<String> _getImageUrls() {
    return programItem.images.isNotEmpty ? programItem.images : [];
  }

  Future<void> _shareProgram(BuildContext context) async {
    final httpLink = 'https://bf-azim.ru/programs/${programItem.id}';
    final shareText = '${programItem.title}\n\n$httpLink';

    await Share.share(shareText, subject: programItem.title);
  }

  @override
  Widget build(BuildContext context) {
    final imageUrls = _getImageUrls();
    return BlocProvider(
      create: (context) => PageviewImageCubit(),
      child: ClipRRect(
        clipBehavior: Clip.hardEdge,
        borderRadius: BorderRadiusGeometry.circular(16.r),
        child: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              child: Stack(
                children: [
                  ImagePageView(imagePaths: imageUrls, notList: false),
                  Padding(
                    padding: EdgeInsets.only(top: 233 - 16.h),
                    child: Column(
                      children: [
                        if (imageUrls.length > 1)
                          BlocBuilder<PageviewImageCubit, int>(
                            builder: (context, curruntPage) {
                              return SlideIndicator(length: imageUrls.length, activeIndex: curruntPage);
                            },
                          ),
                        if (imageUrls.length > 1) SizedBox(height: 8.h),
                        Container(
                          decoration: BoxDecoration(color: AppColors.whiteColor, borderRadius: BorderRadius.circular(16.r)),
                          width: double.infinity,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 16.h + 8.h),
                                if (programItem.title != null && programItem.title!.isNotEmpty)
                                  Text(
                                    programItem.title!,
                                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp, color: AppColors.blackColor, height: 1),
                                  ),
                                if (programItem.caption != null && programItem.caption!.isNotEmpty) ...[
                                  SizedBox(height: 8.h),
                                  Text(
                                    programItem.caption!,
                                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14.sp, color: AppColors.blackColor, height: 1),
                                  ),
                                ],

                                SizedBox(height: 16.h + 8.h),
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
    );
  }
}
