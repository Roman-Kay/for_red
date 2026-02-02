import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/donation_bloc/donation_bloc.dart';
import 'package:bf_azim/models/profile/donation.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar.dart';
import 'package:bf_azim/ui/widgets/text/center_text.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/extension.dart';
import 'package:bf_azim/utils/function.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class ProfileDonationsScreen extends StatelessWidget {
  const ProfileDonationsScreen({super.key});

  DateTime? _parseDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DonationBloc()..add(const DonationLoadRequested()),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              SizedBox(height: 18.h),
              TopBar(label: 'Мои пожертвования'),
              Expanded(
                child: BlocBuilder<DonationBloc, DonationState>(
                  builder: (context, state) {
                    if (state is DonationLoading) {
                      return const Center(child: AdaptiveLoadingIndicator());
                    }

                    if (state is DonationError) {
                      return CenterText(name: 'Ошибка загрузки', title: state.message);
                    }

                    if (state is DonationLoaded) {
                      final donations = state.donations;
                      if (donations.isEmpty) {
                        return CenterText(name: 'У вас пока нет пожертвований', title: 'Тут будет текст какой-то, возможно');
                      }

                      return Padding(
                        padding: EdgeInsets.only(top: 8.h),
                        child: ListView.separated(
                          padding: EdgeInsets.only(top: 8.h, left: 16.w, right: 16.w, bottom: 108.h),
                          itemCount: donations.length,
                          itemBuilder: (context, index) {
                            final DonationItem donationItem = donations[index];
                            final DateTime? currentDate = _parseDate(donationItem.createdAt);
                            final DateTime? prevDate = index > 0 ? _parseDate(donations[index - 1].createdAt) : null;

                            final bool showDateHeader =
                                index == 0 || (prevDate != null && currentDate != null && !isSameDay(currentDate, prevDate));
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (showDateHeader && currentDate != null)
                                  Padding(
                                    padding: EdgeInsets.only(bottom: 8.h, top: index != 0 ? 16.h : 0),
                                    child: Text(
                                      formatDonationDate(currentDate),
                                      style: TextStyle(color: AppColors.grey50Color, fontSize: 16.sp, fontWeight: FontWeight.w500),
                                    ),
                                  ),

                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.r), color: AppColors.whiteColor),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                                    child: Row(
                                      children: [
                                        if (donationItem.image != null)
                                          ClipRRect(
                                            borderRadius: BorderRadiusGeometry.circular(16.r),
                                            clipBehavior: Clip.hardEdge,
                                            child: Image.network(
                                              donationItem.image!,
                                              height: 64.h,
                                              width: 64.w,
                                              fit: BoxFit.cover,
                                              loadingBuilder: (context, child, loadingProgress) {
                                                if (loadingProgress == null) return child;
                                                return SizedBox(
                                                  height: 64.h,
                                                  width: 64.w,
                                                  child: Center(
                                                    child: AdaptiveLoadingIndicator(
                                                      value: loadingProgress.expectedTotalBytes != null
                                                          ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                                          : null,
                                                    ),
                                                  ),
                                                );
                                              },
                                              errorBuilder: (context, error, stackTrace) => Container(
                                                height: 64.h,
                                                width: 64.w,
                                                color: AppColors.greyF0Color,
                                              ),
                                            ),
                                          ),
                                        SizedBox(width: 8.w),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                '${donationItem.amount.cleanPrice}₽',
                                                style: TextStyle(color: AppColors.blueColor, fontSize: 16.sp, fontWeight: FontWeight.w600),
                                              ),
                                              SizedBox(height: 4.h),
                                              Text(
                                                donationItem.title ?? 'Пожертвование',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(color: AppColors.blackColor, fontSize: 14.sp, fontWeight: FontWeight.w500),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                          separatorBuilder: (context, index) => SizedBox(height: 8.h),
                        ),
                      );
                    }

                    return CenterText(name: 'У вас пока нет пожертвований', title: 'Тут будет текст какой-то, возможно');
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
