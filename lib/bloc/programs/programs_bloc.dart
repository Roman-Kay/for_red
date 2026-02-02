import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'programs_event.dart';
part 'programs_state.dart';

class ProgramsBloc extends Bloc<ProgramsEvent, ProgramsState> {
  final ApiService _apiService;
  static const int _perPage = 15;

  ProgramsBloc({ApiService? apiService}) : _apiService = apiService ?? ApiService.create(), super(ProgramsInitial()) {
    on<ProgramsLoadInitial>(_onLoadInitial);
    on<ProgramsLoadMore>(_onLoadMore);
    on<ProgramsRefresh>(_onRefresh);
  }

  Future<void> _onLoadInitial(ProgramsLoadInitial event, Emitter<ProgramsState> emit) async {
    emit(const ProgramsLoading(isInitialLoad: true));
    try {
      final response = await _apiService.fetchPrograms(1, _perPage);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(ProgramsLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } catch (e) {
      emit(ProgramsError(e.toString()));
    }
  }

  Future<void> _onLoadMore(ProgramsLoadMore event, Emitter<ProgramsState> emit) async {
    final currentState = state;
    if (currentState is ProgramsLoaded) {
      if (currentState.hasReachedMax) return;

      emit(ProgramsLoading(items: currentState.items, isInitialLoad: false));

      try {
        final nextPage = currentState.pagination.currentPage + 1;
        final response = await _apiService.fetchPrograms(nextPage, _perPage);
        final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
        final updatedItems = [...currentState.items, ...response.data];

        emit(ProgramsLoaded(items: updatedItems, pagination: response.pagination, hasReachedMax: hasReachedMax));
      } catch (e) {
        emit(ProgramsError(e.toString(), items: currentState.items));
      }
    }
  }

  Future<void> _onRefresh(ProgramsRefresh event, Emitter<ProgramsState> emit) async {
    final currentState = state;
    if (currentState is ProgramsLoaded) {
      emit(ProgramsLoading(items: currentState.items, isInitialLoad: false));
    } else {
      emit(const ProgramsLoading(isInitialLoad: true));
    }

    try {
      final response = await _apiService.fetchPrograms(1, _perPage);
      final hasReachedMax = response.pagination.currentPage >= response.pagination.lastPage;
      emit(ProgramsLoaded(items: response.data, pagination: response.pagination, hasReachedMax: hasReachedMax));
    } catch (e) {
      final items = currentState is ProgramsLoaded ? currentState.items : <ProgramItem>[];
      emit(ProgramsError(e.toString(), items: items));
    }
  }
}
