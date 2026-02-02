import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/programs/programs_bloc.dart';
import 'package:bf_azim/ui/screens/profile/components/program_card.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/adaptive_refresh_indicator.dart';
import 'package:bf_azim/ui/widgets/bars/top_bar.dart';
import 'package:bf_azim/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class ProfileProgramsScreen extends StatefulWidget {
  const ProfileProgramsScreen({super.key});

  @override
  State<ProfileProgramsScreen> createState() => _ProfileProgramsScreenState();
}

class _ProfileProgramsScreenState extends State<ProfileProgramsScreen> {
  late ProgramsBloc _programsBloc;
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    _programsBloc = ProgramsBloc()..add(const ProgramsLoadInitial());
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _programsBloc.close();
    super.dispose();
  }

  void _onScroll() {
    if (_isLoadingMore) return;

    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.9) {
      final state = _programsBloc.state;
      if (state is ProgramsLoaded && !state.hasReachedMax) {
        _isLoadingMore = true;
        _programsBloc.add(const ProgramsLoadMore());
        Future.delayed(const Duration(milliseconds: 500), () {
          _isLoadingMore = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _programsBloc,
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              SizedBox(height: 18.h),
              TopBar(label: 'Программы фонда'),
              SizedBox(height: 8.h),
              Expanded(
                child: BlocBuilder<ProgramsBloc, ProgramsState>(
                  builder: (context, state) {
                    if (state is ProgramsLoading && state.isInitialLoad) {
                      return const Center(child: AdaptiveLoadingIndicator());
                    } else if (state is ProgramsError && state.items.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(state.message, style: TextStyle(color: AppColors.redDDColor)),
                            SizedBox(height: 16.h),
                            ElevatedButton(onPressed: () => _programsBloc.add(const ProgramsLoadInitial()), child: const Text('Повторить')),
                          ],
                        ),
                      );
                    } else if (state is ProgramsLoaded || state is ProgramsLoading || state is ProgramsError) {
                      final items = state is ProgramsLoaded
                          ? state.items
                          : state is ProgramsLoading
                          ? state.items
                          : (state as ProgramsError).items;

                      if (items.isEmpty && state is ProgramsLoaded) {
                        return Center(
                          child: Text(
                            'Нет программ',
                            style: TextStyle(fontSize: 16.sp, color: AppColors.greyA4Color),
                          ),
                        );
                      }

                      return AdaptiveRefreshIndicator(
                        onRefresh: () async {
                          _programsBloc.add(const ProgramsRefresh());
                          await Future.delayed(const Duration(seconds: 1));
                        },
                        child: ListView.separated(
                          controller: _scrollController,
                          padding: EdgeInsets.only(top: 8.h, left: 16.w, right: 16.w, bottom: 108.h),
                          itemCount: items.length + (state is ProgramsLoading && !state.isInitialLoad ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index >= items.length) {
                              return const Center(child: AdaptiveLoadingIndicator());
                            }
                            return ProgramCard(programItem: items[index]);
                          },
                          separatorBuilder: (context, index) => SizedBox(height: 16.h),
                        ),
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
