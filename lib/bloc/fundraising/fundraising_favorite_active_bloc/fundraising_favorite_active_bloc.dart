import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'fundraising_favorite_active_event.dart';
part 'fundraising_favorite_active_state.dart';

class FundraisingFavoriteActiveBloc extends Bloc<FundraisingFavoriteActiveEvent, FundraisingFavoriteActiveState> {
  final ApiService _apiService;
  static const int _perPage = 15;

  FundraisingFavoriteActiveBloc({ApiService? apiService})
    : _apiService = apiService ?? ApiService.create(),
      super(FundraisingFavoriteActiveInitial()) {
    on<FundraisingFavoriteActiveLoadInitial>(_onLoadInitial);
    on<FundraisingFavoriteActiveLoadMore>(_onLoadMore);
    on<FundraisingFavoriteActiveRefresh>(_onRefresh);
    on<FundraisingFavoriteActiveSearch>(_onSearch);
    on<FundraisingFavoriteActiveToggleFavorite>(_onToggleFavorite);
  }

  Future<void> _onLoadInitial(FundraisingFavoriteActiveLoadInitial event, Emitter<FundraisingFavoriteActiveState> emit) async {
    emit(const FundraisingFavoriteActiveLoading(isInitialLoad: true));
    try {
      final response = await _apiService.fetchFavoriteFundraisingItems(0, 1, _perPage, null);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(FundraisingFavoriteActiveLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } on DioException catch (e) {
      final isNotFound = e.response?.statusCode == 404;
      emit(FundraisingFavoriteActiveError(e.toString(), isNotFound: isNotFound));
    } catch (e, s) {
      print(s);
      emit(FundraisingFavoriteActiveError(e.toString()));
    }
  }

  Future<void> _onLoadMore(FundraisingFavoriteActiveLoadMore event, Emitter<FundraisingFavoriteActiveState> emit) async {
    final currentState = state;
    if (currentState is FundraisingFavoriteActiveLoaded) {
      if (currentState.hasReachedMax) return;

      emit(FundraisingFavoriteActiveLoading(items: currentState.items, isInitialLoad: false));

      try {
        final nextPage = currentState.pagination.currentPage + 1;
        final response = await _apiService.fetchFavoriteFundraisingItems(0, nextPage, _perPage, null);
        final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
        final updatedItems = [...currentState.items, ...response.data];

        emit(FundraisingFavoriteActiveLoaded(items: updatedItems, pagination: response.pagination, hasReachedMax: hasReachedMax));
      } on DioException catch (e) {
        final isNotFound = e.response?.statusCode == 404;
        emit(FundraisingFavoriteActiveError(e.toString(), items: currentState.items, isNotFound: isNotFound));
      } catch (e) {
        emit(FundraisingFavoriteActiveError(e.toString(), items: currentState.items));
      }
    }
  }

  Future<void> _onRefresh(FundraisingFavoriteActiveRefresh event, Emitter<FundraisingFavoriteActiveState> emit) async {
    final currentState = state;
    if (currentState is FundraisingFavoriteActiveLoaded) {
      emit(FundraisingFavoriteActiveLoading(items: currentState.items, isInitialLoad: false));
    } else {
      emit(const FundraisingFavoriteActiveLoading(isInitialLoad: true));
    }

    try {
      final response = await _apiService.fetchFavoriteFundraisingItems(0, 1, _perPage, null);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(FundraisingFavoriteActiveLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } on DioException catch (e) {
      final items = currentState is FundraisingFavoriteActiveLoaded ? currentState.items : <FundraisingItem>[];
      final isNotFound = e.response?.statusCode == 404;
      emit(FundraisingFavoriteActiveError(e.toString(), items: items, isNotFound: isNotFound));
    } catch (e) {
      final items = currentState is FundraisingFavoriteActiveLoaded ? currentState.items : <FundraisingItem>[];
      emit(FundraisingFavoriteActiveError(e.toString(), items: items));
    }
  }

  Future<void> _onSearch(FundraisingFavoriteActiveSearch event, Emitter<FundraisingFavoriteActiveState> emit) async {
    emit(const FundraisingFavoriteActiveLoading(isInitialLoad: true));
    try {
      final searchQuery = event.search.trim().isEmpty ? null : event.search.trim();
      final response = await _apiService.fetchFavoriteFundraisingItems(0, 1, _perPage, searchQuery);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(FundraisingFavoriteActiveLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } on DioException catch (e) {
      final isNotFound = e.response?.statusCode == 404;
      emit(FundraisingFavoriteActiveError(e.toString(), isNotFound: isNotFound));
    } catch (e) {
      emit(FundraisingFavoriteActiveError(e.toString()));
    }
  }

  Future<void> _onToggleFavorite(FundraisingFavoriteActiveToggleFavorite event, Emitter<FundraisingFavoriteActiveState> emit) async {
    try {
      if (event.isCurrentlyFavorite) {
        // Удаляем из избранного
        await _apiService.removeCollectionFavorite(event.itemId);
      } else {
        // Добавляем в избранное
        await _apiService.addCollectionFavorite(event.itemId);
      }
      // После успешного переключения обновляем список
      final currentState = state;
      if (currentState is FundraisingFavoriteActiveLoaded) {
        if (event.isCurrentlyFavorite) {
          // Удаляем элемент из списка
          final updatedItems = currentState.items.where((item) => item.id != event.itemId).toList();
          emit(
            FundraisingFavoriteActiveLoaded(
              items: updatedItems,
              pagination: currentState.pagination,
              hasReachedMax: currentState.hasReachedMax,
            ),
          );
        } else {
          // Обновляем список, чтобы добавить элемент (если он должен появиться)
          add(const FundraisingFavoriteActiveRefresh());
        }
      } else {
        // Если список не загружен, просто обновляем его
        add(const FundraisingFavoriteActiveRefresh());
      }
    } on DioException catch (e) {
      final currentState = state;
      final items = currentState is FundraisingFavoriteActiveLoaded ? currentState.items : <FundraisingItem>[];
      emit(FundraisingFavoriteActiveError(e.toString(), items: items));
    } catch (e) {
      final currentState = state;
      final items = currentState is FundraisingFavoriteActiveLoaded ? currentState.items : <FundraisingItem>[];
      emit(FundraisingFavoriteActiveError(e.toString(), items: items));
    }
  }
}
