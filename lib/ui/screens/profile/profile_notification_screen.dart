import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/notification/notifications_bloc.dart';
import 'package:bf_azim/models/profile/notification_api.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/adaptive_refresh_indicator.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar.dart';
import 'package:bf_azim/ui/widgets/text/center_text.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/function.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class ProfileNotificationScreen extends StatefulWidget {
  const ProfileNotificationScreen({super.key});

  @override
  State<ProfileNotificationScreen> createState() => _ProfileNotificationScreenState();
}

class _ProfileNotificationScreenState extends State<ProfileNotificationScreen> {
  late final ScrollController _scrollController;
  bool _isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_isLoadingMore) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;

    if (maxScroll > 0 && currentScroll >= maxScroll - 200) {
      final bloc = context.read<NotificationsBloc>();
      final state = bloc.state;
      if (state is NotificationsLoaded && !state.hasReachedMax) {
        setState(() {
          _isLoadingMore = true;
        });
        bloc.add(const NotificationsLoadMore());
      }
    }
  }

  DateTime? _parseDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }

  String _formatNotificationDate(String? dateString) {
    final date = _parseDate(dateString);
    if (date == null) return '';
    return formatDonationDate(date);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationsBloc()..add(const NotificationsLoadInitial()),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              SizedBox(height: 18.h),
              TopBar(label: 'Мои уведомления'),
              Expanded(
                child: BlocListener<NotificationsBloc, NotificationsState>(
                  listener: (context, state) {
                    if (state is NotificationsLoaded || state is NotificationsError) {
                      setState(() {
                        _isLoadingMore = false;
                      });
                    }
                  },
                  child: BlocBuilder<NotificationsBloc, NotificationsState>(
                    builder: (context, state) {
                      if (state is NotificationsLoading && state.isInitialLoad) {
                        return const Center(child: AdaptiveLoadingIndicator());
                      }

                      if (state is NotificationsError && state.items.isEmpty) {
                        return CenterText(name: 'Ошибка загрузки', title: state.message);
                      }

                      final notifications = state is NotificationsLoaded
                          ? state.items
                          : state is NotificationsLoading
                          ? state.items
                          : state is NotificationsError
                          ? state.items
                          : <NotificationApiItem>[];

                      if (state is NotificationsLoaded && notifications.isEmpty) {
                        return CenterText(name: 'У вас пока нет уведомлений', title: 'Тут будет текст какой-то, возможно');
                      }

                      final isLoadingMore = state is NotificationsLoading && !state.isInitialLoad;

                      return AdaptiveRefreshIndicator(
                        onRefresh: () async {
                          context.read<NotificationsBloc>().add(const NotificationsRefresh());
                          await Future.delayed(const Duration(milliseconds: 500));
                        },
                        child: Padding(
                          padding: EdgeInsets.only(top: 8.h),
                          child: ListView.separated(
                            controller: _scrollController,
                            padding: EdgeInsets.only(top: 8.h, left: 16.w, right: 16.w, bottom: 108.h),
                            itemCount: notifications.length + (isLoadingMore || _isLoadingMore ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index >= notifications.length) {
                                return const Center(
                                  child: const Padding(padding: EdgeInsets.all(16.0), child: AdaptiveLoadingIndicator()),
                                );
                              }

                              final notificationItem = notifications[index];
                              final dateStr = _formatNotificationDate(notificationItem.createdAt);

                              return Container(
                                width: double.infinity,
                                decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r), color: AppColors.whiteColor),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
                                  child: Column(
                                    spacing: 4.h,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        dateStr,
                                        style: TextStyle(color: AppColors.blueColor, fontSize: 14.sp, fontWeight: FontWeight.w600),
                                      ),
                                      Text(
                                        notificationItem.title,
                                        style: TextStyle(color: AppColors.blackColor, fontSize: 14.sp, fontWeight: FontWeight.w500),
                                      ),
                                      if (notificationItem.description != null && notificationItem.description!.isNotEmpty)
                                        Text(
                                          notificationItem.description!,
                                          style: TextStyle(color: AppColors.grey50Color, fontSize: 14.sp, fontWeight: FontWeight.w400),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (context, index) => SizedBox(height: 8.h),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
