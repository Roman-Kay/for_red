import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/partners/partners_bloc.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar.dart';
import 'package:bf_azim/ui/widgets/containers/custom_container.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class ProfilePartnersScreen extends StatelessWidget {
  const ProfilePartnersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PartnersBloc()..add(const PartnersLoadRequested()),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              SizedBox(height: 18.h),
              TopBar(label: 'Наши партнеры'),
              SizedBox(height: 8.h),
              Expanded(
                child: BlocBuilder<PartnersBloc, PartnersState>(
                  builder: (context, state) {
                    if (state is PartnersLoading) {
                      return const Center(child: AdaptiveLoadingIndicator());
                    } else if (state is PartnersError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(state.message, style: TextStyle(color: AppColors.redDDColor)),
                            SizedBox(height: 16.h),
                            ElevatedButton(
                              onPressed: () => context.read<PartnersBloc>().add(const PartnersLoadRequested()),
                              child: const Text('Повторить'),
                            ),
                          ],
                        ),
                      );
                    } else if (state is PartnersLoaded) {
                      return ListView(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        children: [
                          SizedBox(height: 18.h),
                          CustomContainer(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                              child: Text(
                                'На этой странице находятся организации, которым не безразлична судьба людей Республики Дагестан.\n\nПартнёры благотворительного фонда активно помогают детям-сиротам, многодетным и молообеспеченным семьям тем самым поддерживают деятельность Фонда.\n\nМы открыты к сотрудничеству с организациями, для которых общечеловеческие ценности:\nлюбовь и забота — не пустые слова.\n\nКоллектив Благотворительного Фонда «Азим» признателен за помощь,\nпонимание и содействие.',
                                style: TextStyle(color: AppColors.blackColor, fontSize: 16.sp, fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                          SizedBox(height: 8.h),
                          if (state.items.isNotEmpty)
                            Wrap(
                              spacing: 8.w,
                              runSpacing: 8.h,
                              children: state.items.where((partner) => partner.images[0].isNotEmpty).map((partner) {
                                return SizedBox(
                                  width: (MediaQuery.of(context).size.width - 32.w - 8.w) / 2,
                                  child: CustomContainer(
                                    height: 72.h,
                                    shadow: false,
                                    child: Center(
                                      child: Image.network(
                                        partner.images[0],
                                        width: 155.w,
                                        fit: BoxFit.fitWidth,
                                        loadingBuilder: (context, child, loadingProgress) {
                                          if (loadingProgress == null) return child;
                                          return Container(
                                            height: 72.h,
                                            width: 155.w,
                                            color: AppColors.greyD8Color,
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
                                          height: 72.h,
                                          width: 155.w,
                                          color: AppColors.greyD8Color,
                                          child: const Icon(Icons.error_outline),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          SizedBox(height: 108.h),
                        ],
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
