part of 'programs_bloc.dart';

sealed class ProgramsState extends Equatable {
  const ProgramsState();

  @override
  List<Object> get props => [];
}

final class ProgramsInitial extends ProgramsState {}

final class ProgramsLoading extends ProgramsState {
  final List<ProgramItem> items;
  final bool isInitialLoad;

  const ProgramsLoading({this.items = const [], this.isInitialLoad = true});

  @override
  List<Object> get props => [items, isInitialLoad];
}

final class ProgramsLoaded extends ProgramsState {
  final List<ProgramItem> items;
  final Pagination pagination;
  final bool hasReachedMax;

  const ProgramsLoaded({required this.items, required this.pagination, required this.hasReachedMax});

  @override
  List<Object> get props => [items, pagination, hasReachedMax];
}

final class ProgramsError extends ProgramsState {
  final String message;
  final List<ProgramItem> items;

  const ProgramsError(this.message, {this.items = const []});

  @override
  List<Object> get props => [message, items];
}
