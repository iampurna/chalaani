import '../../../domain/entities/reward_entity.dart';

abstract class RewardState {
  const RewardState();
}

class RewardInitial extends RewardState {}

class RewardLoading extends RewardState {}

class RewardLoaded extends RewardState {
  final RewardEntity reward;

  const RewardLoaded(this.reward);
}

class RewardOperationSuccess extends RewardState {
  final String message;

  const RewardOperationSuccess(this.message);
}

class RewardError extends RewardState {
  final String message;
  final bool canRetry;
  final void Function()? onRetry;

  const RewardError(this.message, {this.canRetry = false, this.onRetry});
}
