import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/arrow/arrow_cubit.dart';
import 'package:bf_azim/bloc/faq/faq_bloc.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar.dart';
import 'package:bf_azim/ui/widgets/buttons/form_for_button.dart';
import 'package:bf_azim/ui/widgets/containers/custom_container.dart';
import 'package:bf_azim/ui/widgets/drop_down/animated_arrow.dart';
import 'package:bf_azim/ui/widgets/drop_down/custom_drop_down_menu.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/html_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class ProfileFaqScreen extends StatelessWidget {
  const ProfileFaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FaqBloc()..add(const FaqLoadRequested()),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              SizedBox(height: 18.h),
              TopBar(label: 'Часто задаваемые\nвопросы'),
              SizedBox(height: 8.h),
              Expanded(
                child: BlocBuilder<FaqBloc, FaqState>(
                  builder: (context, state) {
                    if (state is FaqLoading) {
                      return const Center(child: AdaptiveLoadingIndicator());
                    } else if (state is FaqError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(state.message, style: TextStyle(color: AppColors.redDDColor)),
                            SizedBox(height: 16.h),
                            ElevatedButton(
                              onPressed: () => context.read<FaqBloc>().add(const FaqLoadRequested()),
                              child: const Text('Повторить'),
                            ),
                          ],
                        ),
                      );
                    } else if (state is FaqLoaded) {
                      if (state.items.isEmpty) {
                        return Center(
                          child: Text(
                            'Нет вопросов',
                            style: TextStyle(fontSize: 16.sp, color: AppColors.greyA4Color),
                          ),
                        );
                      }
                      return ListView.separated(
                        itemCount: state.items.length,
                        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 37.h, bottom: 108.h),
                        itemBuilder: (context, index) {
                          final FaqItem faqItem = state.items[index];
                          return BlocProvider(
                            create: (context) => ArrowCubit(),
                            child: BlocBuilder<ArrowCubit, bool>(
                              builder: (context, isOpen) {
                                return CustomContainer(
                                  shadow: false,
                                  child: FormForButton(
                                    onPressed: () => context.read<ArrowCubit>().changePossition(),
                                    borderRadius: BorderRadius.circular(16.r),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                                      child: Column(
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  faqItem.question,
                                                  style: TextStyle(
                                                    color: AppColors.blackColor,
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 12.w),
                                              AnimatedArrow(isOpen: isOpen),
                                            ],
                                          ),
                                          CustomDropDownMenu(
                                            borderRadius: BorderRadius.zero,
                                            isOpen: isOpen,
                                            child: Padding(
                                              padding: EdgeInsets.only(top: 8.h),
                                              child: Text(
                                                stripHtmlTags(faqItem.answer),
                                                style: TextStyle(
                                                  color: AppColors.blackColor.withValues(alpha: 0.5),
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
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
                        },
                        separatorBuilder: (context, index) => SizedBox(height: 8.h),
                      );
                    }
                    return const SizedBox.shrink();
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
