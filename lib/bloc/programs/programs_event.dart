part of 'programs_bloc.dart';

sealed class ProgramsEvent extends Equatable {
  const ProgramsEvent();

  @override
  List<Object> get props => [];
}

final class ProgramsLoadInitial extends ProgramsEvent {
  const ProgramsLoadInitial();
}

final class ProgramsLoadMore extends ProgramsEvent {
  const ProgramsLoadMore();
}

final class ProgramsRefresh extends ProgramsEvent {
  const ProgramsRefresh();
}
