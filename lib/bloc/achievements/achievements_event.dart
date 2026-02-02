part of 'achievements_bloc.dart';

sealed class AchievementsEvent extends Equatable {
  const AchievementsEvent();

  @override
  List<Object> get props => [];
}

final class AchievementsLoadRequested extends AchievementsEvent {
  const AchievementsLoadRequested();
}

