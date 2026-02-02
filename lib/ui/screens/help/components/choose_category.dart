import 'package:bf_azim/bloc/arrow/arrow_cubit.dart';
import 'package:bf_azim/bloc/help/categories_bloc/categories_bloc.dart';
import 'package:bf_azim/bloc/help/help_choose_text_list.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/buttons/form_for_button.dart';
import 'package:bf_azim/ui/widgets/buttons/widget_button.dart';
import 'package:bf_azim/ui/widgets/drop_down/animated_arrow.dart';
import 'package:bf_azim/ui/widgets/drop_down/custom_drop_down_menu.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChooseCategory extends StatelessWidget {
  final List<String> chooseList;
  const ChooseCategory({super.key, required this.chooseList});

  @override
  Widget build(BuildContext context) {
    String chooseCategory = chooseList.first;

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ArrowCubit()),
        BlocProvider(create: (context) => CategoriesBloc()..add(CategoriesRequested())),
      ],
      child: BlocBuilder<ArrowCubit, bool>(
        builder: (context, isOpen) {
          return BlocBuilder<CategoriesBloc, CategoriesState>(
            builder: (context, categoriesState) {
              return Column(
                children: [
                  WidgetButton(
                    onPressed: () => context.read<ArrowCubit>().changePossition(),
                    color: AppColors.whiteColor,
                    height: 56.h,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              chooseCategory == '' ? 'Выберите категорию' : chooseCategory,
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 16.sp,
                                color: chooseCategory == '' ? AppColors.grey50Color : AppColors.blackColor,
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          AnimatedArrow(isOpen: isOpen),
                        ],
                      ),
                    ),
                  ),
                  CustomDropDownMenu(
                    borderRadius: BorderRadius.circular(8.r),
                    isOpen: isOpen,
                    child: Padding(
                      padding: EdgeInsets.only(top: 8.h),
                      child: ClipRRect(
                        clipBehavior: Clip.hardEdge,
                        borderRadius: BorderRadius.circular(16.r),
                        child: Container(
                          constraints: BoxConstraints(maxHeight: 123.h),
                          color: AppColors.whiteColor,
                          child: _buildCategoriesList(context, categoriesState, isOpen),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildCategoriesList(BuildContext context, CategoriesState state, bool isOpen) {
    if (state is CategoriesLoading) {
      return SizedBox(
        height: 41.h,
        child: Center(
          child: SizedBox(width: 20.w, height: 20.h, child: AdaptiveLoadingIndicator(size: 20, strokeWidth: 2)),
        ),
      );
    }

    if (state is CategoriesError) {
      return SizedBox(
        height: 41.h,
        child: Center(
          child: Text(
            'Ошибка загрузки категорий',
            style: TextStyle(fontSize: 14.sp, color: AppColors.redDDColor),
          ),
        ),
      );
    }

    if (state is CategoriesSuccess) {
      final categories = state.categories;
      if (categories.isEmpty) {
        return SizedBox(
          height: 41.h,
          child: Center(
            child: Text(
              'Категории не найдены',
              style: TextStyle(fontSize: 14.sp, color: AppColors.grey50Color),
            ),
          ),
        );
      }

      return ListView.separated(
        itemCount: categories.length,
        itemBuilder: (BuildContext context, int index) {
          final category = categories[index];
          return SizedBox(
            height: 41.h,
            child: FormForButton(
              onPressed: () {
                context.read<HelpChooseTextList>().changeChooseCategory(category: category);
                context.read<ArrowCubit>().changePossition();
              },
              borderRadius: BorderRadius.zero,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    category.title,
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15.sp, color: AppColors.grey50Color),
                  ),
                ),
              ),
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) => Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Container(width: double.infinity, height: 1, color: AppColors.grey3CColor.withValues(alpha: 0.36)),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
