import 'package:equatable/equatable.dart';

abstract class RewardEvent extends Equatable {
  const RewardEvent();

  @override
  List<Object?> get props => [];
}

class LoadRewardData extends RewardEvent {
  final bool isRetry;

  const LoadRewardData({this.isRetry = false});
}

class ClaimDailyReward extends RewardEvent {}

class WatchAd extends RewardEvent {}

class UnlockFeature extends RewardEvent {
  final String featureId;
  final int cost;

  const UnlockFeature(this.featureId, this.cost);

  @override
  List<Object?> get props => [featureId, cost];
}

class ShareApp extends RewardEvent {}
