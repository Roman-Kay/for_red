import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/achievements/achievements_bloc.dart';
import 'package:bf_azim/bloc/profile/profile_info_bloc/profile_info_bloc.dart';
import 'package:bf_azim/main.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/models/profile/profile_container_item.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/ui/screens/profile/components/row_container.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar_row.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/adaptive_refresh_indicator.dart';
import 'package:bf_azim/ui/widgets/buttons/circle_button.dart';
import 'package:bf_azim/ui/widgets/buttons/widget_button.dart';
import 'package:bf_azim/ui/widgets/containers/custom_container.dart';
import 'package:bf_azim/ui/widgets/network_circle_avatar.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/images.dart';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/svg.dart';

@RoutePage()
class ProfileMainScreen extends StatefulWidget {
  const ProfileMainScreen({super.key});

  @override
  State<ProfileMainScreen> createState() => _ProfileMainScreenState();
}

class _ProfileMainScreenState extends State<ProfileMainScreen> {
  @override
  void initState() {
    print(333);
    super.initState();
  }

  final List<ProfileContainerItem> listOfProfileContainerItems = [
    ProfileContainerItem(svgName: AppSvg.clipboard, text: 'Программы фонда', route: ProfileProgramsRoute()),
    ProfileContainerItem(svgName: AppSvg.message, text: 'Частые вопросы', route: ProfileFaqRoute()),
    ProfileContainerItem(svgName: AppSvg.peopleSecond, text: 'Партнеры', route: ProfilePartnersRoute()),
    ProfileContainerItem(
      svgName: AppSvg.notification,
      text: 'Оповещения фонда',
      route: phone == '' ? AuthPhoneRoute() : ProfileNotificationRoute(),
    ),
  ];

  // Сохраняем последние загруженные данные, чтобы они отображались во время обновления
  String? _lastDisplayName;
  String _lastTotalDonations = '0';

  String _getCollectionsWord(int count) {
    if (count % 10 == 1 && count % 100 != 11) {
      return 'сбор';
    } else if (count % 10 >= 2 && count % 10 <= 4 && (count % 100 < 10 || count % 100 >= 20)) {
      return 'сбора';
    } else {
      return 'сборов';
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            final bloc = ProfileInfoBloc();
            // Загружаем профиль после создания bloc
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _checkTokenAndLoadProfile(bloc);
            });
            return bloc;
          },
        ),
        BlocProvider(create: (context) => AchievementsBloc()..add(const AchievementsLoadRequested())),
      ],
      child: BlocListener<ProfileInfoBloc, ProfileInfoState>(
        listener: (context, state) {
          if (state is ProfileInfoError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: AppColors.redDDColor, duration: const Duration(seconds: 3)),
            );
          }
        },
        child: BlocBuilder<ProfileInfoBloc, ProfileInfoState>(
          builder: (context, profileState) {
            // Получаем данные профиля из состояния
            String displayName = '';
            String totalDonations = '0';
            int collectionsCount = 0;
            String? profileEmail;
            bool isLoading = profileState is ProfileInfoLoading;
            bool hasProfile = profileState is ProfileInfoSuccess;

            if (hasProfile) {
              final profileInfo = profileState.profileInfo;
              // Используем имя из профиля, если оно есть
              if (profileInfo.name != null && profileInfo.name!.isNotEmpty) {
                displayName = profileInfo.name!;
                _lastDisplayName = displayName;
                name = profileInfo.name!;
              } else {
                displayName = name.isNotEmpty ? name : '';
                if (displayName.isNotEmpty) {
                  _lastDisplayName = displayName;
                }
              }
              totalDonations = (profileInfo.totalDonations ?? '0').toString();
              collectionsCount = profileInfo.collectionsCount;
              profileEmail = profileInfo.email;
              _lastTotalDonations = totalDonations.toString();
              // Обновляем глобальные переменные
              if (profileInfo.telephone != null && profileInfo.telephone!.isNotEmpty) {
                phone = profileInfo.telephone!;
              }
              if (profileInfo.email != null && profileInfo.email!.isNotEmpty) {
                email = profileInfo.email!;
              }
            } else if (isLoading) {
              // Во время загрузки используем последние сохраненные данные
              displayName = _lastDisplayName ?? name;
              totalDonations = _lastTotalDonations;
            } else {
              // Если данных нет, используем глобальную переменную
              displayName = name;
            }

            // Проверяем наличие токена для отображения кнопки авторизации
            // Используем FutureBuilder только для проверки токена, без запроса профиля
            return FutureBuilder<String?>(
              future: const FlutterSecureStorage().read(key: 'auth_token'),
              builder: (context, snapshot) {
                final hasToken = snapshot.data != null && snapshot.data!.isNotEmpty;

                return SafeArea(
                  child: Column(
                    children: [
                      SizedBox(height: 16.h),
                      TopBarRow(
                        label:
                            'Здравствуйте,${displayName == '' ? '\nдобрый человек!' : '\n$displayName!'}${profileEmail != null && profileEmail.isNotEmpty ? '\n$profileEmail' : ''}',
                        circleButton: CircleButton(
                          svg: AppSvg.settings,
                          onPressed: () => context.router.push(phone == '' ? AuthPhoneRoute() : ProfileSettingsRoute()),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Expanded(
                        child: AdaptiveRefreshIndicator(
                          onRefresh: () async {
                            final bloc = context.read<ProfileInfoBloc>();
                            final token = await const FlutterSecureStorage().read(key: 'auth_token');
                            if (token != null && token.isNotEmpty) {
                              bloc.add(ProfileInfoRequested());
                              // Ждем завершения загрузки (максимум 10 секунд)
                              try {
                                await bloc.stream.where((state) => state is! ProfileInfoLoading).first.timeout(const Duration(seconds: 10));
                              } catch (_) {
                                // Игнорируем таймаут
                              }
                            }
                          },
                          child: ListView(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            children: [
                              SizedBox(height: 8.h),
                              Row(
                                spacing: 16.w,
                                children: [
                                  RowContainer(
                                    name: 'Мои\nпожертвования',
                                    onPressed: () => context.router.push(phone == '' ? AuthPhoneRoute() : ProfileDonationsRoute()),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        if (isLoading)
                                          SizedBox(width: 20.w, height: 20.h, child: AdaptiveLoadingIndicator(size: 20, strokeWidth: 2))
                                        else
                                          Text(
                                            '$totalDonations₽',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 24.sp, color: AppColors.blackColor),
                                          ),
                                        Text(
                                          '$collectionsCount ${_getCollectionsWord(collectionsCount)}',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, color: AppColors.grey50Color),
                                        ),
                                      ],
                                    ),
                                  ),
                                  BlocBuilder<AchievementsBloc, AchievementsState>(
                                    builder: (context, achievementsState) {
                                      List<AchievementItem> achievements = [];
                                      if (achievementsState is AchievementsLoaded) {
                                        achievements = achievementsState.achievements.take(2).toList();
                                      }

                                      return RowContainer(
                                        name: 'Мои\nдостижения',
                                        onPressed: () => context.router.push(ProfileAchievementRoute()),
                                        child: Row(
                                          spacing: 12.w,
                                          children: List.generate(2, (index) {
                                            if (index < achievements.length) {
                                              final achievement = achievements[index];
                                              final isUnlocked = achievement.unlockedAt != null;
                                              return Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  if (isUnlocked == false) Image.asset(AppImages.lock, height: 24.h),
                                                  Opacity(
                                                    opacity: isUnlocked ? 1 : 0.3,
                                                    child: NetworkCircleAvatar(
                                                      imageUrl: achievement.imageUrl,
                                                      radius: 32.w,
                                                      backgroundColor: AppColors.greyF0Color,
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }
                                            return CircleAvatar(radius: 32.w, backgroundColor: AppColors.greyF0Color);
                                          }),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                              SizedBox(height: 16.h),
                              if (!hasToken)
                                WidgetButton(
                                  onPressed: () {
                                    context.router.push(AuthPhoneRoute());
                                  },
                                  foregroundWhite: true,
                                  height: 56.h,
                                  gradient: AppColors.blueGradient,
                                  child: Text(
                                    'Авторизоваться',
                                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp, color: AppColors.whiteColor),
                                  ),
                                ),
                              if (!hasToken) SizedBox(height: 16.h),
                              CustomContainer(
                                gradient: AppColors.blueGradient,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                                  child: Column(
                                    spacing: 12.h,
                                    children: [
                                      Text(
                                        'Помогать благотворительному фонду «Азим»',
                                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20.sp, color: AppColors.whiteColor),
                                      ),
                                      WidgetButton(
                                        onPressed: () => context.router.push(PaymentSubscribeRoute()),
                                        color: AppColors.whiteColor,
                                        child: Text(
                                          'Поддержать',
                                          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp, color: AppColors.blackColor),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Column(
                                spacing: 8.h,
                                children: List.generate(listOfProfileContainerItems.length, (index) {
                                  ProfileContainerItem profileContainerItem = listOfProfileContainerItems[index];
                                  return WidgetButton(
                                    onPressed: () => context.router.push(profileContainerItem.route),
                                    height: 56.h,
                                    color: AppColors.whiteColor,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                                      child: Row(
                                        children: [
                                          SvgPicture.asset(profileContainerItem.svgName, height: 24.h),
                                          SizedBox(width: 12.w),
                                          Text(
                                            profileContainerItem.text,
                                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp, color: AppColors.blackColor),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                              SizedBox(height: 108.h),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Future<void> _checkTokenAndLoadProfile(ProfileInfoBloc bloc) async {
    if (!mounted) return;
    const storage = FlutterSecureStorage();
    final token = await storage.read(key: 'auth_token');
    if (token != null && token.isNotEmpty && mounted) {
      bloc.add(ProfileInfoRequested());
    }
  }
}
