import '../entities/reward_entity.dart';

abstract class RewardRepository {
  Future<RewardEntity> getRewardData();
  Future<void> claimDailyReward();
  Future<void> watchAd();
  Future<void> unlockFeature(String featureId, int cost);
  Future<void> shareApp();
}
