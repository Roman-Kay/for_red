import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/fundraising/fundraising_active_bloc/fundraising_active_bloc.dart';
import 'package:bf_azim/bloc/fundraising/fundraising_close_bloc/fundraising_close_bloc.dart';
import 'package:bf_azim/bloc/fundraising/fundraising_favorite_active_bloc/fundraising_favorite_active_bloc.dart';
import 'package:bf_azim/bloc/fundraising/fundraising_favorite_closed_bloc/fundraising_favorite_closed_bloc.dart';
import 'package:bf_azim/main.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/bars/navigation_bar.dart';
import 'package:bf_azim/ui/widgets/buttons/form_for_button.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:bf_azim/utils/images.dart';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class StarButton extends StatefulWidget {
  final FundraisingItem fundraisingItem;
  final bool active;

  const StarButton({super.key, required this.fundraisingItem, required this.active});

  @override
  State<StarButton> createState() => _StarButtonState();
}

class _StarButtonState extends State<StarButton> {
  bool _isLoading = false;
  bool _isFavorite = false;
  StreamSubscription? _subscription;
  dynamic _currentBloc;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.fundraisingItem.isFavorite ?? false;
  }

  @override
  void didUpdateWidget(StarButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.fundraisingItem.isFavorite != widget.fundraisingItem.isFavorite) {
      _isFavorite = widget.fundraisingItem.isFavorite ?? false;
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _currentBloc?.close();
    super.dispose();
  }

  void _toggleFavorite() {
    if (phone == '') {
      context.router.push(AuthPhoneRoute());
    } else {
      if (_isLoading) return;
      setState(() {
        _isLoading = true;
      });

      if (widget.active) {
        // Для активных сборов
        final bloc = FundraisingFavoriteActiveBloc();
        _currentBloc = bloc;
        bloc.add(FundraisingFavoriteActiveToggleFavorite(widget.fundraisingItem.id, isCurrentlyFavorite: _isFavorite));

        _subscription = bloc.stream.listen((state) {
          if (!mounted) return;

          if (state is FundraisingFavoriteActiveError) {
            setState(() {
              _isLoading = false;
            });
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Ошибка'), backgroundColor: Colors.red));
            _subscription?.cancel();
            bloc.close();
            _currentBloc = null;
          } else if (state is FundraisingFavoriteActiveLoaded || state is FundraisingFavoriteActiveInitial) {
            setState(() {
              _isLoading = false;
              _isFavorite = !_isFavorite;
            });
            // Обновляем состояние обычного списка
            try {
              final activeBloc = context.read<FundraisingActiveBloc>();
              activeBloc.add(FundraisingActiveUpdateFavorite(widget.fundraisingItem.id, _isFavorite));
            } catch (e) {
              // Блок может быть недоступен, это нормально
            }
            _subscription?.cancel();
            bloc.close();
            _currentBloc = null;
          }
        });
      } else {
        // Для закрытых сборов
        final bloc = FundraisingFavoriteClosedBloc();
        _currentBloc = bloc;
        bloc.add(FundraisingFavoriteClosedToggleFavorite(widget.fundraisingItem.id, isCurrentlyFavorite: _isFavorite));

        _subscription = bloc.stream.listen((state) {
          if (!mounted) return;

          if (state is FundraisingFavoriteClosedError) {
            setState(() {
              _isLoading = false;
            });
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Ошибка'), backgroundColor: Colors.red));
            _subscription?.cancel();
            bloc.close();
            _currentBloc = null;
          } else if (state is FundraisingFavoriteClosedLoaded || state is FundraisingFavoriteClosedInitial) {
            setState(() {
              _isLoading = false;
              _isFavorite = !_isFavorite;
            });
            // Обновляем состояние обычного списка
            try {
              final closeBloc = context.read<FundraisingCloseBloc>();
              closeBloc.add(FundraisingCloseUpdateFavorite(widget.fundraisingItem.id, _isFavorite));
            } catch (e) {
              // Блок может быть недоступен, это нормально
            }
            _subscription?.cancel();
            bloc.close();
            _currentBloc = null;
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34.r,
      width: 34.r,
      decoration: BoxDecoration(color: AppColors.whiteColor, borderRadius: BorderRadius.circular(100)),
      child: FormForButton(
        borderRadius: BorderRadius.circular(100),
        onPressed: _isLoading ? null : _toggleFavorite,
        child: Center(
          child: _isLoading
              ? SizedBox(
                  width: 18.h,
                  height: 18.h,
                  child: AdaptiveLoadingIndicator(size: 18, strokeWidth: 2, color: AppColors.blackColor),
                )
              : phone == ''
              ? SvgPicture.asset(AppSvg.star, height: 18.h)
              : _isFavorite
              ? Image.asset(AppImages.starActive, height: 18.h)
              : SvgPicture.asset(AppSvg.star, height: 18.h),
        ),
      ),
    );
  }
}
