import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/bloc/fundraising/fundraising_active_bloc/fundraising_active_bloc.dart';
import 'package:bf_azim/bloc/fundraising/fundraising_favorite_active_bloc/fundraising_favorite_active_bloc.dart';
import 'package:bf_azim/bloc/fundraising/fundraising_favorite_closed_bloc/fundraising_favorite_closed_bloc.dart';
import 'package:bf_azim/bloc/fundraising/fundraising_close_bloc/fundraising_close_bloc.dart';
import 'package:bf_azim/main.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/router/router.dart';
import 'package:bf_azim/ui/screens/fundraising/components/fundraising_card.dart';
import 'package:bf_azim/ui/screens/fundraising/fundraising_search_sheet.dart';
import 'package:bf_azim/ui/screens/fundraising/fundraising_favorite_search_sheet.dart';
import 'package:bf_azim/ui/widgets/adaptive_loading_indicator.dart';
import 'package:bf_azim/ui/widgets/adaptive_refresh_indicator.dart';
import 'package:bf_azim/ui/widgets/buttons/circle_button.dart';
import 'package:bf_azim/ui/widgets/sheets/custom_sheet.dart';
import 'package:bf_azim/utils/images.dart';
import 'package:bf_azim/utils/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

@RoutePage()
class FundraisingListScreen extends StatefulWidget {
  final bool active;

  const FundraisingListScreen({super.key, required this.active});

  @override
  State<FundraisingListScreen> createState() => _FundraisingListScreenState();
}

class _FundraisingListScreenState extends State<FundraisingListScreen> {
  late final ScrollController _scrollController;
  FundraisingActiveBloc? _activeBloc;
  FundraisingCloseBloc? _closeBloc;
  FundraisingFavoriteActiveBloc? _favoriteActiveBloc;
  FundraisingFavoriteClosedBloc? _favoriteClosedBloc;
  bool _isLoadingMore = false;
  bool _isFavoriteMode = false;
  String? _lastAuthToken;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
    
    // Инициализируем BLoC'и для активных/неактивных сборов
    if (widget.active) {
      _activeBloc = FundraisingActiveBloc()..add(const FundraisingActiveLoadInitial());
    } else {
      _closeBloc = FundraisingCloseBloc()..add(const FundraisingCloseLoadInitial());
    }
    
    // Загружаем текущий токен асинхронно
    _loadAuthToken();
  }

  Future<void> _loadAuthToken() async {
    final storage = const FlutterSecureStorage();
    _lastAuthToken = await storage.read(key: 'auth_token');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _checkAuthTokenChange();
  }

  Future<void> _checkAuthTokenChange() async {
    if (!mounted) return;
    
    final storage = const FlutterSecureStorage();
    final currentToken = await storage.read(key: 'auth_token');
    
    // Если токен изменился - перезагружаем все данные
    if (_lastAuthToken != currentToken) {
      _lastAuthToken = currentToken;
      
      if (!mounted) return;
      
      // Перезагружаем активные/неактивные сборы
      if (widget.active) {
        _activeBloc?.add(const FundraisingActiveRefresh());
      } else {
        _closeBloc?.add(const FundraisingCloseRefresh());
      }
      
      // Закрываем и очищаем BLoC'и избранного, если мы в режиме избранного
      if (_isFavoriteMode) {
        if (mounted) {
          setState(() {
            _isFavoriteMode = false;
            _favoriteActiveBloc?.close();
            _favoriteClosedBloc?.close();
            _favoriteActiveBloc = null;
            _favoriteClosedBloc = null;
          });
        }
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _activeBloc?.close();
    _closeBloc?.close();
    _favoriteActiveBloc?.close();
    _favoriteClosedBloc?.close();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_isLoadingMore) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;

    if (maxScroll > 0 && currentScroll >= maxScroll - 200) {
      if (_isFavoriteMode) {
        if (widget.active && _favoriteActiveBloc != null) {
          final state = _favoriteActiveBloc!.state;
          if (state is FundraisingFavoriteActiveLoaded && !state.hasReachedMax) {
            _isLoadingMore = true;
            _favoriteActiveBloc!.add(const FundraisingFavoriteActiveLoadMore());
          }
        } else if (!widget.active && _favoriteClosedBloc != null) {
          final state = _favoriteClosedBloc!.state;
          if (state is FundraisingFavoriteClosedLoaded && !state.hasReachedMax) {
            _isLoadingMore = true;
            _favoriteClosedBloc!.add(const FundraisingFavoriteClosedLoadMore());
          }
        }
      } else {
        if (widget.active && _activeBloc != null) {
          final state = _activeBloc!.state;
          if (state is FundraisingActiveLoaded && !state.hasReachedMax) {
            _isLoadingMore = true;
            _activeBloc!.add(const FundraisingActiveLoadMore());
          }
        } else if (!widget.active && _closeBloc != null) {
          final state = _closeBloc!.state;
          if (state is FundraisingCloseLoaded && !state.hasReachedMax) {
            _isLoadingMore = true;
            _closeBloc!.add(const FundraisingCloseLoadMore());
          }
        }
      }
    }
  }

  void _toggleFavoriteMode() {
    if (phone == '') {
      context.router.push(AuthPhoneRoute());
    } else {
      setState(() {
        _isFavoriteMode = !_isFavoriteMode;
        _isLoadingMore = false;

        if (_isFavoriteMode) {
          // Переключаемся на избранные - создаем блок только если его еще нет
          if (widget.active) {
            if (_favoriteActiveBloc == null) {
              _favoriteActiveBloc = FundraisingFavoriteActiveBloc()..add(const FundraisingFavoriteActiveLoadInitial());
            } else {
              // Обновляем список при возврате в режим избранных
              _favoriteActiveBloc!.add(const FundraisingFavoriteActiveRefresh());
            }
          } else {
            if (_favoriteClosedBloc == null) {
              _favoriteClosedBloc = FundraisingFavoriteClosedBloc()..add(const FundraisingFavoriteClosedLoadInitial());
            } else {
              // Обновляем список при возврате в режим избранных
              _favoriteClosedBloc!.add(const FundraisingFavoriteClosedRefresh());
            }
          }
        } else {
          // Возвращаемся к обычным - обновляем список, чтобы отразить изменения избранного
          if (widget.active) {
            if (_activeBloc == null) {
              _activeBloc = FundraisingActiveBloc()..add(const FundraisingActiveLoadInitial());
            } else {
              // Обновляем список при возврате из режима избранных
              _activeBloc!.add(const FundraisingActiveRefresh());
            }
          } else {
            if (_closeBloc == null) {
              _closeBloc = FundraisingCloseBloc()..add(const FundraisingCloseLoadInitial());
            } else {
              // Обновляем список при возврате из режима избранных
              _closeBloc!.add(const FundraisingCloseRefresh());
            }
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: widget.active ? _buildActiveList() : _buildClosedList());
  }

  Widget _buildFavoriteActiveList() {
    if (_favoriteActiveBloc == null) {
      return const Center(child: AdaptiveLoadingIndicator());
    }
    return BlocProvider.value(
      value: _favoriteActiveBloc!,
      child: BlocListener<FundraisingFavoriteActiveBloc, FundraisingFavoriteActiveState>(
        listener: (context, state) {
          if (state is FundraisingFavoriteActiveLoaded || state is FundraisingFavoriteActiveError) {
            _isLoadingMore = false;
          }
        },
        child: BlocBuilder<FundraisingFavoriteActiveBloc, FundraisingFavoriteActiveState>(
          builder: (context, state) {
            List<FundraisingItem> listOfFundraisingItems = [];
            bool isLoading = false;
            bool isLoadingMore = false;
            String? errorMessage;

            if (state is FundraisingFavoriteActiveLoading) {
              isLoading = state.isInitialLoad;
              isLoadingMore = !state.isInitialLoad;
              listOfFundraisingItems = state.items;
            } else if (state is FundraisingFavoriteActiveLoaded) {
              listOfFundraisingItems = state.items;
            } else if (state is FundraisingFavoriteActiveError) {
              errorMessage = state.isNotFound ? null : state.message;
              listOfFundraisingItems = state.items;
            }

            return _buildListContent(
              listOfFundraisingItems: listOfFundraisingItems,
              isLoading: isLoading,
              isLoadingMore: isLoadingMore,
              errorMessage: errorMessage,
              isNotFound: state is FundraisingFavoriteActiveError && state.isNotFound,
              onRefresh: () {
                _favoriteActiveBloc?.add(const FundraisingFavoriteActiveRefresh());
              },
              onRetry: () {
                _favoriteActiveBloc?.add(const FundraisingFavoriteActiveLoadInitial());
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildFavoriteClosedList() {
    if (_favoriteClosedBloc == null) {
      return const Center(child: AdaptiveLoadingIndicator());
    }
    return BlocProvider.value(
      value: _favoriteClosedBloc!,
      child: BlocListener<FundraisingFavoriteClosedBloc, FundraisingFavoriteClosedState>(
        listener: (context, state) {
          if (state is FundraisingFavoriteClosedLoaded || state is FundraisingFavoriteClosedError) {
            _isLoadingMore = false;
          }
        },
        child: BlocBuilder<FundraisingFavoriteClosedBloc, FundraisingFavoriteClosedState>(
          builder: (context, state) {
            List<FundraisingItem> listOfFundraisingItems = [];
            bool isLoading = false;
            bool isLoadingMore = false;
            String? errorMessage;

            if (state is FundraisingFavoriteClosedLoading) {
              isLoading = state.isInitialLoad;
              isLoadingMore = !state.isInitialLoad;
              listOfFundraisingItems = state.items;
            } else if (state is FundraisingFavoriteClosedLoaded) {
              listOfFundraisingItems = state.items;
            } else if (state is FundraisingFavoriteClosedError) {
              errorMessage = state.isNotFound ? null : state.message;
              listOfFundraisingItems = state.items;
            }

            return _buildListContent(
              listOfFundraisingItems: listOfFundraisingItems,
              isLoading: isLoading,
              isLoadingMore: isLoadingMore,
              errorMessage: errorMessage,
              isNotFound: state is FundraisingFavoriteClosedError && state.isNotFound,
              onRefresh: () {
                _favoriteClosedBloc?.add(const FundraisingFavoriteClosedRefresh());
              },
              onRetry: () {
                _favoriteClosedBloc?.add(const FundraisingFavoriteClosedLoadInitial());
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildListContent({
    required List<FundraisingItem> listOfFundraisingItems,
    required bool isLoading,
    required bool isLoadingMore,
    required String? errorMessage,
    bool isNotFound = false,
    required VoidCallback onRefresh,
    required VoidCallback onRetry,
  }) {
    return Column(
      children: [
        SizedBox(height: 16.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              Image.asset(AppImages.logo, height: 45.h),
              Spacer(),
              CircleButton(
                onPressed: () {
                  if (_isFavoriteMode) {
                    // Поиск для избранных
                    if (widget.active && _favoriteActiveBloc != null) {
                      showCustomSheet(
                        context: context,
                        label: 'Поиск',
                        child: BlocProvider.value(
                          value: _favoriteActiveBloc!,
                          child: FundraisingFavoriteSearchSheet(active: widget.active),
                        ),
                      );
                    } else if (!widget.active && _favoriteClosedBloc != null) {
                      showCustomSheet(
                        context: context,
                        label: 'Поиск',
                        child: BlocProvider.value(
                          value: _favoriteClosedBloc!,
                          child: FundraisingFavoriteSearchSheet(active: widget.active),
                        ),
                      );
                    }
                    return;
                  }
                  if (widget.active && _activeBloc != null) {
                    showCustomSheet(
                      context: context,
                      label: 'Поиск',
                      child: BlocProvider.value(
                        value: _activeBloc!,
                        child: FundraisingSearchSheet(active: widget.active),
                      ),
                    );
                  } else if (!widget.active && _closeBloc != null) {
                    showCustomSheet(
                      context: context,
                      label: 'Поиск',
                      child: BlocProvider.value(
                        value: _closeBloc!,
                        child: FundraisingSearchSheet(active: widget.active),
                      ),
                    );
                  }
                },
                svg: AppSvg.search,
              ),
              SizedBox(width: 8.w),
              CircleButton(onPressed: _toggleFavoriteMode, image: _isFavoriteMode ? AppImages.starActive : null, svg: AppSvg.star),
            ],
          ),
        ),
        SizedBox(height: 8.h),
        Expanded(
          child: AdaptiveRefreshIndicator(
            onRefresh: () async {
              onRefresh();
              await Future.delayed(const Duration(milliseconds: 500));
            },
            child: isLoading && listOfFundraisingItems.isEmpty
                ? const Center(child: AdaptiveLoadingIndicator())
                : isNotFound && listOfFundraisingItems.isEmpty
                ? const Center(child: Text('Избранных сборов не найдено'))
                : errorMessage != null && listOfFundraisingItems.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(errorMessage),
                        SizedBox(height: 16.h),
                        ElevatedButton(onPressed: onRetry, child: const Text('Повторить')),
                      ],
                    ),
                  )
                : ListView.separated(
                    controller: _scrollController,
                    padding: EdgeInsets.only(top: 8.h, left: 16.w, right: 16.w, bottom: 108.h),
                    itemCount: listOfFundraisingItems.length + (isLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index >= listOfFundraisingItems.length) {
                        return const Center(
                          child: const Padding(padding: EdgeInsets.all(16.0), child: AdaptiveLoadingIndicator()),
                        );
                      }
                      return FundraisingCard(fundraisingItem: listOfFundraisingItems[index], active: widget.active, notList: false);
                    },
                    separatorBuilder: (context, index) => SizedBox(height: 16.h),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildActiveList() {
    if (_isFavoriteMode) {
      return _buildFavoriteActiveList();
    }

    if (_activeBloc == null) {
      return const Center(child: AdaptiveLoadingIndicator());
    }
    return BlocProvider.value(
      value: _activeBloc!,
      child: BlocListener<FundraisingActiveBloc, FundraisingActiveState>(
        listener: (context, state) {
          if (state is FundraisingActiveLoaded || state is FundraisingActiveError) {
            _isLoadingMore = false;
          }
        },
        child: BlocBuilder<FundraisingActiveBloc, FundraisingActiveState>(
          builder: (context, state) {
            List<FundraisingItem> listOfFundraisingItems = [];
            bool isLoading = false;
            bool isLoadingMore = false;
            String? errorMessage;

            if (state is FundraisingActiveLoading) {
              isLoading = state.isInitialLoad;
              isLoadingMore = !state.isInitialLoad;
              listOfFundraisingItems = state.items;
            } else if (state is FundraisingActiveLoaded) {
              listOfFundraisingItems = state.items;
            } else if (state is FundraisingActiveError) {
              errorMessage = state.message;
              listOfFundraisingItems = state.items;
            }

            return _buildListContent(
              listOfFundraisingItems: listOfFundraisingItems,
              isLoading: isLoading,
              isLoadingMore: isLoadingMore,
              errorMessage: errorMessage,
              onRefresh: () {
                _activeBloc?.add(const FundraisingActiveRefresh());
              },
              onRetry: () {
                _activeBloc?.add(const FundraisingActiveLoadInitial());
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildClosedList() {
    if (_isFavoriteMode) {
      return _buildFavoriteClosedList();
    }

    if (_closeBloc == null) {
      return const Center(child: AdaptiveLoadingIndicator());
    }
    return BlocProvider.value(
      value: _closeBloc!,
      child: BlocListener<FundraisingCloseBloc, FundraisingCloseState>(
        listener: (context, state) {
          if (state is FundraisingCloseLoaded || state is FundraisingCloseError) {
            _isLoadingMore = false;
          }
        },
        child: BlocBuilder<FundraisingCloseBloc, FundraisingCloseState>(
          builder: (context, state) {
            List<FundraisingItem> listOfFundraisingItems = [];
            bool isLoading = false;
            bool isLoadingMore = false;
            String? errorMessage;

            if (state is FundraisingCloseLoading) {
              isLoading = state.isInitialLoad;
              isLoadingMore = !state.isInitialLoad;
              listOfFundraisingItems = state.items;
            } else if (state is FundraisingCloseLoaded) {
              listOfFundraisingItems = state.items;
            } else if (state is FundraisingCloseError) {
              errorMessage = state.message;
              listOfFundraisingItems = state.items;
            }

            return _buildListContent(
              listOfFundraisingItems: listOfFundraisingItems,
              isLoading: isLoading,
              isLoadingMore: isLoadingMore,
              errorMessage: errorMessage,
              onRefresh: () {
                _closeBloc?.add(const FundraisingCloseRefresh());
              },
              onRetry: () {
                _closeBloc?.add(const FundraisingCloseLoadInitial());
              },
            );
          },
        ),
      ),
    );
  }
}
