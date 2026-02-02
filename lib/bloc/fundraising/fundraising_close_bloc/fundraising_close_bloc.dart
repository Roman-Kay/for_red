import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'fundraising_close_event.dart';
part 'fundraising_close_state.dart';

class FundraisingCloseBloc extends Bloc<FundraisingCloseEvent, FundraisingCloseState> {
  final ApiService _apiService;
  static const int _perPage = 15;

  FundraisingCloseBloc({ApiService? apiService}) : _apiService = apiService ?? ApiService.create(), super(FundraisingCloseInitial()) {
    on<FundraisingCloseLoadInitial>(_onLoadInitial);
    on<FundraisingCloseLoadMore>(_onLoadMore);
    on<FundraisingCloseRefresh>(_onRefresh);
    on<FundraisingCloseSearch>(_onSearch);
    on<FundraisingCloseUpdateFavorite>(_onUpdateFavorite);
  }

  Future<void> _onLoadInitial(FundraisingCloseLoadInitial event, Emitter<FundraisingCloseState> emit) async {
    emit(const FundraisingCloseLoading(isInitialLoad: true));
    try {
      final response = await _apiService.fetchFundraisingItems(1, 1, _perPage, null);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(FundraisingCloseLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } catch (e) {
      emit(FundraisingCloseError(e.toString()));
    }
  }

  Future<void> _onLoadMore(FundraisingCloseLoadMore event, Emitter<FundraisingCloseState> emit) async {
    final currentState = state;
    if (currentState is FundraisingCloseLoaded) {
      if (currentState.hasReachedMax) return;

      emit(FundraisingCloseLoading(items: currentState.items, isInitialLoad: false));

      try {
        final nextPage = currentState.pagination.currentPage + 1;
        final response = await _apiService.fetchFundraisingItems(1, nextPage, _perPage, null);
        final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
        final updatedItems = [...currentState.items, ...response.data];

        emit(FundraisingCloseLoaded(items: updatedItems, pagination: response.pagination, hasReachedMax: hasReachedMax));
      } catch (e) {
        emit(FundraisingCloseError(e.toString(), items: currentState.items));
      }
    }
  }

  Future<void> _onRefresh(FundraisingCloseRefresh event, Emitter<FundraisingCloseState> emit) async {
    final currentState = state;
    if (currentState is FundraisingCloseLoaded) {
      emit(FundraisingCloseLoading(items: currentState.items, isInitialLoad: false));
    } else {
      emit(const FundraisingCloseLoading(isInitialLoad: true));
    }

    try {
      final response = await _apiService.fetchFundraisingItems(1, 1, _perPage, null);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(FundraisingCloseLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } catch (e) {
      final items = currentState is FundraisingCloseLoaded ? currentState.items : <FundraisingItem>[];
      emit(FundraisingCloseError(e.toString(), items: items));
    }
  }

  Future<void> _onSearch(FundraisingCloseSearch event, Emitter<FundraisingCloseState> emit) async {
    emit(const FundraisingCloseLoading(isInitialLoad: true));
    try {
      final searchQuery = event.search.trim().isEmpty ? null : event.search.trim();
      final response = await _apiService.fetchFundraisingItems(1, 1, _perPage, searchQuery);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(FundraisingCloseLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } catch (e) {
      emit(FundraisingCloseError(e.toString()));
    }
  }

  Future<void> _onUpdateFavorite(FundraisingCloseUpdateFavorite event, Emitter<FundraisingCloseState> emit) async {
    final currentState = state;
    if (currentState is FundraisingCloseLoaded) {
      final updatedItems = currentState.items.map((item) {
        if (item.id == event.itemId) {
          return item.copyWith(isFavorite: event.isFavorite);
        }
        return item;
      }).toList();
      emit(FundraisingCloseLoaded(items: updatedItems, pagination: currentState.pagination, hasReachedMax: currentState.hasReachedMax));
    }
  }
}
