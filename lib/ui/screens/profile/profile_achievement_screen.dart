import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/achievements/achievements_bloc.dart';
import 'package:bf_azim/ui/screens/profile/profile_info_achivament_dialog.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar.dart';
import 'package:bf_azim/ui/widgets/buttons/form_for_button.dart';
import 'package:bf_azim/ui/widgets/containers/custom_container.dart';
import 'package:bf_azim/ui/widgets/network_circle_avatar.dart';
import 'package:bf_azim/ui/widgets/text/center_text.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class ProfileAchievementScreen extends StatelessWidget {
  const ProfileAchievementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AchievementsBloc()..add(const AchievementsLoadRequested()),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              SizedBox(height: 18.h),
              TopBar(label: 'Мои достижения'),
              Expanded(
                child: BlocBuilder<AchievementsBloc, AchievementsState>(
                  builder: (context, state) {
                    if (state is AchievementsLoading) {
                      return const Center(child: AdaptiveLoadingIndicator());
                    }

                    if (state is AchievementsError) {
                      return CenterText(name: 'Ошибка загрузки', title: state.message);
                    }

                    if (state is AchievementsLoaded) {
                      final achievements = state.achievements;
                      if (achievements.isEmpty) {
                        return CenterText(name: 'У вас пока нет достижений', title: 'Тут будет текст какой-то, возможно');
                      }

                      return Padding(
                        padding: EdgeInsets.only(top: 8.h),
                        child: GridView.builder(
                          padding: EdgeInsets.only(top: 8.h, left: 16.w, right: 16.w, bottom: 108.h),
                          itemCount: achievements.length,
                          cacheExtent: 175.w,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 8.h,
                            crossAxisSpacing: 8.w,
                          ),
                          itemBuilder: (BuildContext context, int index) {
                            final achievement = achievements[index];
                            return CustomContainer(
                              shadow: false,
                              child: FormForButton(
                                borderRadius: BorderRadius.circular(16.r),
                                onPressed: () => showDialog(
                                  context: context,
                                  builder: (context) => ProfileInfoAchivamentDialog(achievement: achievement),
                                ),
                                child: Center(
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      if (achievement.unlockedAt == null) Image.asset(AppImages.lock, height: 36.h),
                                        Opacity(
                                          opacity: (achievement.unlockedAt == null) ? 0.3 : 1,
                                          child: NetworkCircleAvatar(
                                            imageUrl: achievement.imageUrl,
                                            radius: 50.r,
                                            backgroundColor: AppColors.greyF0Color,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    }

                    return CenterText(name: 'У вас пока нет достижений', title: 'Тут будет текст какой-то, возможно');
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
