part of 'achievements_bloc.dart';

sealed class AchievementsState extends Equatable {
  const AchievementsState();

  @override
  List<Object> get props => [];
}

final class AchievementsInitial extends AchievementsState {}

final class AchievementsLoading extends AchievementsState {}

final class AchievementsLoaded extends AchievementsState {
  final List<AchievementItem> achievements;

  const AchievementsLoaded({required this.achievements});

  @override
  List<Object> get props => [achievements];
}

final class AchievementsError extends AchievementsState {
  final String message;

  const AchievementsError(this.message);

  @override
  List<Object> get props => [message];
}

