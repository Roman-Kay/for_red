import 'package:bf_azim/api/api.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'donation_event.dart';
part 'donation_state.dart';

class DonationBloc extends Bloc<DonationEvent, DonationState> {
  final ApiService _apiService;
  static const int _perPage = 15;

  DonationBloc({ApiService? apiService}) : _apiService = apiService ?? ApiService.create(), super(DonationInitial()) {
    on<DonationLoadRequested>(_onLoadRequested);
  }

  Future<void> _onLoadRequested(DonationLoadRequested event, Emitter<DonationState> emit) async {
    emit(DonationLoading());
    try {
      final response = await _apiService.fetchDonations(event.page, _perPage);
      emit(DonationLoaded(donations: response.data, pagination: response.pagination));
    } on DioException catch (e) {
      String errorMessage = 'Ошибка загрузки пожертвований';
      if (e.response != null && e.response!.data != null) {
        try {
          errorMessage = e.response?.data['message']?.toString() ?? errorMessage;
        } catch (_) {}
      }
      emit(DonationError(errorMessage));
    } catch (e) {
      emit(DonationError(e.toString()));
    }
  }
}
