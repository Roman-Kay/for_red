import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'notifications_event.dart';
part 'notifications_state.dart';

class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  final ApiService _apiService;
  static const int _perPage = 20;

  NotificationsBloc({ApiService? apiService}) : _apiService = apiService ?? ApiService.create(), super(NotificationsInitial()) {
    on<NotificationsLoadInitial>(_onLoadInitial);
    on<NotificationsLoadMore>(_onLoadMore);
    on<NotificationsRefresh>(_onRefresh);
  }

  Future<void> _onLoadInitial(NotificationsLoadInitial event, Emitter<NotificationsState> emit) async {
    emit(const NotificationsLoading(isInitialLoad: true));
    try {
      final response = await _apiService.fetchNotifications(1, _perPage);
      final hasReachedMax = response.data.pagination.currentPage >= response.data.pagination.lastPage;
      emit(NotificationsLoaded(items: response.data.notifications, pagination: response.data.pagination, hasReachedMax: hasReachedMax));
    } on DioException catch (e) {
      String errorMessage = 'Ошибка загрузки уведомлений';
      if (e.response != null && e.response!.data != null) {
        final data = e.response!.data;
        if (data is Map<String, dynamic> && data.containsKey('message')) {
          errorMessage = data['message'].toString();
        }
      } else {
        errorMessage = e.message ?? errorMessage;
      }
      emit(NotificationsError(errorMessage));
    } catch (e) {
      emit(NotificationsError(e.toString()));
    }
  }

  Future<void> _onLoadMore(NotificationsLoadMore event, Emitter<NotificationsState> emit) async {
    final currentState = state;
    if (currentState is NotificationsLoaded) {
      if (currentState.hasReachedMax) return;

      emit(NotificationsLoading(items: currentState.items, isInitialLoad: false));

      try {
        final nextPage = currentState.pagination.currentPage + 1;
        final response = await _apiService.fetchNotifications(nextPage, _perPage);
        final hasReachedMax = response.data.pagination.currentPage >= response.data.pagination.lastPage;
        final updatedItems = [...currentState.items, ...response.data.notifications];

        emit(NotificationsLoaded(items: updatedItems, pagination: response.data.pagination, hasReachedMax: hasReachedMax));
      } on DioException catch (e) {
        String errorMessage = 'Ошибка загрузки уведомлений';
        if (e.response != null && e.response!.data != null) {
          final data = e.response!.data;
          if (data is Map<String, dynamic> && data.containsKey('message')) {
            errorMessage = data['message'].toString();
          }
        } else {
          errorMessage = e.message ?? errorMessage;
        }
        emit(NotificationsError(errorMessage, items: currentState.items));
      } catch (e) {
        emit(NotificationsError(e.toString(), items: currentState.items));
      }
    }
  }

  Future<void> _onRefresh(NotificationsRefresh event, Emitter<NotificationsState> emit) async {
    final currentState = state;
    if (currentState is NotificationsLoaded) {
      emit(NotificationsLoading(items: currentState.items, isInitialLoad: false));
    } else {
      emit(const NotificationsLoading(isInitialLoad: true));
    }

    try {
      final response = await _apiService.fetchNotifications(1, _perPage);
      final hasReachedMax = response.data.pagination.currentPage >= response.data.pagination.lastPage;
      emit(NotificationsLoaded(items: response.data.notifications, pagination: response.data.pagination, hasReachedMax: hasReachedMax));
    } on DioException catch (e) {
      String errorMessage = 'Ошибка обновления уведомлений';
      if (e.response != null && e.response!.data != null) {
        final data = e.response!.data;
        if (data is Map<String, dynamic> && data.containsKey('message')) {
          errorMessage = data['message'].toString();
        }
      } else {
        errorMessage = e.message ?? errorMessage;
      }
      final items = currentState is NotificationsLoaded ? currentState.items : <NotificationApiItem>[];
      emit(NotificationsError(errorMessage, items: items));
    } catch (e) {
      final items = currentState is NotificationsLoaded ? currentState.items : <NotificationApiItem>[];
      emit(NotificationsError(e.toString(), items: items));
    }
  }
}

