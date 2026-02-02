import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'fundraising_favorite_closed_event.dart';
part 'fundraising_favorite_closed_state.dart';

class FundraisingFavoriteClosedBloc extends Bloc<FundraisingFavoriteClosedEvent, FundraisingFavoriteClosedState> {
  final ApiService _apiService;
  static const int _perPage = 15;

  FundraisingFavoriteClosedBloc({ApiService? apiService})
    : _apiService = apiService ?? ApiService.create(),
      super(FundraisingFavoriteClosedInitial()) {
    on<FundraisingFavoriteClosedLoadInitial>(_onLoadInitial);
    on<FundraisingFavoriteClosedLoadMore>(_onLoadMore);
    on<FundraisingFavoriteClosedRefresh>(_onRefresh);
    on<FundraisingFavoriteClosedSearch>(_onSearch);
    on<FundraisingFavoriteClosedToggleFavorite>(_onToggleFavorite);
  }

  Future<void> _onLoadInitial(FundraisingFavoriteClosedLoadInitial event, Emitter<FundraisingFavoriteClosedState> emit) async {
    emit(const FundraisingFavoriteClosedLoading(isInitialLoad: true));
    try {
      final response = await _apiService.fetchFavoriteFundraisingItems(1, 1, _perPage, null);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(FundraisingFavoriteClosedLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } on DioException catch (e) {
      final isNotFound = e.response?.statusCode == 404;
      emit(FundraisingFavoriteClosedError(e.toString(), isNotFound: isNotFound));
    } catch (e, s) {
      print(s);
      emit(FundraisingFavoriteClosedError(e.toString()));
    }
  }

  Future<void> _onLoadMore(FundraisingFavoriteClosedLoadMore event, Emitter<FundraisingFavoriteClosedState> emit) async {
    final currentState = state;
    if (currentState is FundraisingFavoriteClosedLoaded) {
      if (currentState.hasReachedMax) return;

      emit(FundraisingFavoriteClosedLoading(items: currentState.items, isInitialLoad: false));

      try {
        final nextPage = currentState.pagination.currentPage + 1;
        final response = await _apiService.fetchFavoriteFundraisingItems(1, nextPage, _perPage, null);
        final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
        final updatedItems = [...currentState.items, ...response.data];

        emit(FundraisingFavoriteClosedLoaded(items: updatedItems, pagination: response.pagination, hasReachedMax: hasReachedMax));
      } on DioException catch (e) {
        final isNotFound = e.response?.statusCode == 404;
        emit(FundraisingFavoriteClosedError(e.toString(), items: currentState.items, isNotFound: isNotFound));
      } catch (e) {
        emit(FundraisingFavoriteClosedError(e.toString(), items: currentState.items));
      }
    }
  }

  Future<void> _onRefresh(FundraisingFavoriteClosedRefresh event, Emitter<FundraisingFavoriteClosedState> emit) async {
    final currentState = state;
    if (currentState is FundraisingFavoriteClosedLoaded) {
      emit(FundraisingFavoriteClosedLoading(items: currentState.items, isInitialLoad: false));
    } else {
      emit(const FundraisingFavoriteClosedLoading(isInitialLoad: true));
    }

    try {
      final response = await _apiService.fetchFavoriteFundraisingItems(1, 1, _perPage, null);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(FundraisingFavoriteClosedLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } on DioException catch (e) {
      final items = currentState is FundraisingFavoriteClosedLoaded ? currentState.items : <FundraisingItem>[];
      final isNotFound = e.response?.statusCode == 404;
      emit(FundraisingFavoriteClosedError(e.toString(), items: items, isNotFound: isNotFound));
    } catch (e) {
      final items = currentState is FundraisingFavoriteClosedLoaded ? currentState.items : <FundraisingItem>[];
      emit(FundraisingFavoriteClosedError(e.toString(), items: items));
    }
  }

  Future<void> _onSearch(FundraisingFavoriteClosedSearch event, Emitter<FundraisingFavoriteClosedState> emit) async {
    emit(const FundraisingFavoriteClosedLoading(isInitialLoad: true));
    try {
      final searchQuery = event.search.trim().isEmpty ? null : event.search.trim();
      final response = await _apiService.fetchFavoriteFundraisingItems(1, 1, _perPage, searchQuery);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(FundraisingFavoriteClosedLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } on DioException catch (e) {
      final isNotFound = e.response?.statusCode == 404;
      emit(FundraisingFavoriteClosedError(e.toString(), isNotFound: isNotFound));
    } catch (e) {
      emit(FundraisingFavoriteClosedError(e.toString()));
    }
  }

  Future<void> _onToggleFavorite(FundraisingFavoriteClosedToggleFavorite event, Emitter<FundraisingFavoriteClosedState> emit) async {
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
      if (currentState is FundraisingFavoriteClosedLoaded) {
        if (event.isCurrentlyFavorite) {
          // Удаляем элемент из списка
          final updatedItems = currentState.items.where((item) => item.id != event.itemId).toList();
          emit(
            FundraisingFavoriteClosedLoaded(
              items: updatedItems,
              pagination: currentState.pagination,
              hasReachedMax: currentState.hasReachedMax,
            ),
          );
        } else {
          // Обновляем список, чтобы добавить элемент (если он должен появиться)
          add(const FundraisingFavoriteClosedRefresh());
        }
      } else {
        // Если список не загружен, просто обновляем его
        add(const FundraisingFavoriteClosedRefresh());
      }
    } on DioException catch (e) {
      final currentState = state;
      final items = currentState is FundraisingFavoriteClosedLoaded ? currentState.items : <FundraisingItem>[];
      emit(FundraisingFavoriteClosedError(e.toString(), items: items));
    } catch (e) {
      final currentState = state;
      final items = currentState is FundraisingFavoriteClosedLoaded ? currentState.items : <FundraisingItem>[];
      emit(FundraisingFavoriteClosedError(e.toString(), items: items));
    }
  }
}
