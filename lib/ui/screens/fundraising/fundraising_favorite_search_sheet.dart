import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/fundraising/fundraising_favorite_active_bloc/fundraising_favorite_active_bloc.dart';
import 'package:bf_azim/bloc/fundraising/fundraising_favorite_closed_bloc/fundraising_favorite_closed_bloc.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/text_field/custom_text_field.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class FundraisingFavoriteSearchSheet extends StatefulWidget {
  final bool active;

  const FundraisingFavoriteSearchSheet({super.key, required this.active});

  @override
  State<FundraisingFavoriteSearchSheet> createState() => _FundraisingFavoriteSearchSheetState();
}

class _FundraisingFavoriteSearchSheetState extends State<FundraisingFavoriteSearchSheet> {
  late final TextEditingController _searchController;
  late final FocusNode _focusNode;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _focusNode = FocusNode();
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      if (widget.active) {
        context.read<FundraisingFavoriteActiveBloc>().add(FundraisingFavoriteActiveSearch(value));
      } else {
        context.read<FundraisingFavoriteClosedBloc>().add(FundraisingFavoriteClosedSearch(value));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxHeight = MediaQuery.of(context).size.height * 0.8;
        return SizedBox(
          height: maxHeight,
          child: Column(
            children: [
              SizedBox(height: 16.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: CustomTextField(
                  controller: _searchController,
                  focusNode: _focusNode,
                  hintText: 'Какой сбор ищете?',
                  prefixIcon: SvgPicture.asset(AppSvg.search, height: 24.h),
                  onChanged: _onSearchChanged,
                ),
              ),
              SizedBox(height: 8.h),
              Expanded(
                child: widget.active
                    ? BlocBuilder<FundraisingFavoriteActiveBloc, FundraisingFavoriteActiveState>(
                        builder: (context, state) {
                          return _buildSearchResults(state);
                        },
                      )
                    : BlocBuilder<FundraisingFavoriteClosedBloc, FundraisingFavoriteClosedState>(
                        builder: (context, state) {
                          return _buildSearchResults(state);
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSearchResults(dynamic state) {
    if (state is FundraisingFavoriteActiveLoading || state is FundraisingFavoriteClosedLoading) {
      return const Center(child: AdaptiveLoadingIndicator());
    }

    List<FundraisingItem> items = [];
    String? errorMessage;
    bool isNotFound = false;

    if (state is FundraisingFavoriteActiveLoaded) {
      items = state.items;
    } else if (state is FundraisingFavoriteClosedLoaded) {
      items = state.items;
    } else if (state is FundraisingFavoriteActiveError) {
      errorMessage = state.isNotFound ? null : state.message;
      items = state.items;
      isNotFound = state.isNotFound;
    } else if (state is FundraisingFavoriteClosedError) {
      errorMessage = state.isNotFound ? null : state.message;
      items = state.items;
      isNotFound = state.isNotFound;
    }

    if (errorMessage != null && items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(errorMessage, style: TextStyle(color: AppColors.redDDColor)),
            SizedBox(height: 16.h),
            ElevatedButton(
              onPressed: () {
                if (widget.active) {
                  context.read<FundraisingFavoriteActiveBloc>().add(FundraisingFavoriteActiveSearch(_searchController.text));
                } else {
                  context.read<FundraisingFavoriteClosedBloc>().add(FundraisingFavoriteClosedSearch(_searchController.text));
                }
              },
              child: const Text('Повторить'),
            ),
          ],
        ),
      );
    }

    if (isNotFound || (items.isEmpty && _searchController.text.trim().isNotEmpty)) {
      return Center(
        child: Text(
          'Ничего не найдено',
          style: TextStyle(fontSize: 16.sp, color: AppColors.greyA4Color),
        ),
      );
    }

    if (items.isEmpty) {
      return Center(
        child: Text(
          'Введите запрос для поиска',
          style: TextStyle(fontSize: 16.sp, color: AppColors.greyA4Color),
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.only(top: 16.h, left: 16.w, right: 16.w, bottom: 108.h),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final FundraisingItem fundraisingItem = items[index];
        return GestureDetector(
          onTap: () {
            context.router.push(FundraisingInfoRoute(fundraisingItem: fundraisingItem, active: widget.active));
          },
          child: SizedBox(
            height: 48.h,
            child: Row(
              children: [
                ClipRRect(
                  clipBehavior: Clip.hardEdge,
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image.network(
                    fundraisingItem.images[0],
                    height: 48.h,
                    width: 48.w,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return SizedBox(
                        height: 48.h,
                        width: 48.w,
                        child: Center(
                          child: AdaptiveLoadingIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) => Container(height: 48.h, width: 48.w, color: AppColors.greyD8Color),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        fundraisingItem.title,
                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, color: AppColors.blackColor),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        fundraisingItem.price != null ? '${fundraisingItem.price}₽' : '',
                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, color: AppColors.greyA4Color),
                      ),
                    ],
                  ),
                ),
                Transform.flip(flipX: true, child: SvgPicture.asset(AppSvg.arrow, height: 24.h)),
              ],
            ),
          ),
        );
      },
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
    );
  }
}

