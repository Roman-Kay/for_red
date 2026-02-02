import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'fundraising_active_event.dart';
part 'fundraising_active_state.dart';

class FundraisingActiveBloc extends Bloc<FundraisingActiveEvent, FundraisingActiveState> {
  final ApiService _apiService;
  static const int _perPage = 15;

  FundraisingActiveBloc({ApiService? apiService}) : _apiService = apiService ?? ApiService.create(), super(FundraisingActiveInitial()) {
    on<FundraisingActiveLoadInitial>(_onLoadInitial);
    on<FundraisingActiveLoadMore>(_onLoadMore);
    on<FundraisingActiveRefresh>(_onRefresh);
    on<FundraisingActiveSearch>(_onSearch);
    on<FundraisingActiveUpdateFavorite>(_onUpdateFavorite);
  }

  Future<void> _onLoadInitial(FundraisingActiveLoadInitial event, Emitter<FundraisingActiveState> emit) async {
    emit(const FundraisingActiveLoading(isInitialLoad: true));
    try {
      final response = await _apiService.fetchFundraisingItems(0, 1, _perPage, null);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(FundraisingActiveLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } catch (e, s) {
      print(s);
      emit(FundraisingActiveError(e.toString()));
    }
  }

  Future<void> _onLoadMore(FundraisingActiveLoadMore event, Emitter<FundraisingActiveState> emit) async {
    final currentState = state;
    if (currentState is FundraisingActiveLoaded) {
      if (currentState.hasReachedMax) return;

      emit(FundraisingActiveLoading(items: currentState.items, isInitialLoad: false));

      try {
        final nextPage = currentState.pagination.currentPage + 1;
        final response = await _apiService.fetchFundraisingItems(0, nextPage, _perPage, null);
        final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
        final updatedItems = [...currentState.items, ...response.data];

        emit(FundraisingActiveLoaded(items: updatedItems, pagination: response.pagination, hasReachedMax: hasReachedMax));
      } catch (e) {
        emit(FundraisingActiveError(e.toString(), items: currentState.items));
      }
    }
  }

  Future<void> _onRefresh(FundraisingActiveRefresh event, Emitter<FundraisingActiveState> emit) async {
    final currentState = state;
    if (currentState is FundraisingActiveLoaded) {
      emit(FundraisingActiveLoading(items: currentState.items, isInitialLoad: false));
    } else {
      emit(const FundraisingActiveLoading(isInitialLoad: true));
    }

    try {
      final response = await _apiService.fetchFundraisingItems(0, 1, _perPage, null);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(FundraisingActiveLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } catch (e) {
      final items = currentState is FundraisingActiveLoaded ? currentState.items : <FundraisingItem>[];
      emit(FundraisingActiveError(e.toString(), items: items));
    }
  }

  Future<void> _onSearch(FundraisingActiveSearch event, Emitter<FundraisingActiveState> emit) async {
    emit(const FundraisingActiveLoading(isInitialLoad: true));
    try {
      final searchQuery = event.search.trim().isEmpty ? null : event.search.trim();
      final response = await _apiService.fetchFundraisingItems(0, 1, _perPage, searchQuery);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(FundraisingActiveLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } catch (e) {
      emit(FundraisingActiveError(e.toString()));
    }
  }

  Future<void> _onUpdateFavorite(FundraisingActiveUpdateFavorite event, Emitter<FundraisingActiveState> emit) async {
    final currentState = state;
    if (currentState is FundraisingActiveLoaded) {
      final updatedItems = currentState.items.map((item) {
        if (item.id == event.itemId) {
          return item.copyWith(isFavorite: event.isFavorite);
        }
        return item;
      }).toList();
      emit(FundraisingActiveLoaded(items: updatedItems, pagination: currentState.pagination, hasReachedMax: currentState.hasReachedMax));
    }
  }
}
