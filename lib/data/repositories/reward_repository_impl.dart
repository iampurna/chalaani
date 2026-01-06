import '../../domain/entities/reward_entity.dart';
import '../../domain/repositories/reward_repository.dart';
import '../datasources/reward_local_datasource.dart';

class RewardRepositoryImpl implements RewardRepository {
  final RewardLocalDataSource localDataSource;

  RewardRepositoryImpl(this.localDataSource);

  @override
  Future<RewardEntity> getRewardData() async {
    try {
      return await localDataSource.getRewardData();
    } catch (e) {
      throw Exception('Failed to fetch reward data: ${e.toString()}');
    }
  }

  @override
  Future<void> claimDailyReward() async {
    try {
      await localDataSource.claimDailyReward();
    } catch (e) {
      throw Exception('Failed to claim daily reward: ${e.toString()}');
    }
  }

  @override
  Future<void> watchAd() async {
    try {
      await localDataSource.watchAd();
    } catch (e) {
      throw Exception('Failed to process ad reward: ${e.toString()}');
    }
  }

  @override
  Future<void> unlockFeature(String featureId, int cost) async {
    try {
      await localDataSource.unlockFeature(featureId, cost);
    } catch (e) {
      throw Exception('Failed to unlock feature: ${e.toString()}');
    }
  }

  @override
  Future<void> shareApp() async {
    // Share app logic would go here
    // For now, just a placeholder
  }
}
