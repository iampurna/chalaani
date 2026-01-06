import '../models/reward_model.dart';
import '../../domain/entities/reward_entity.dart';
import '../../core/objectbox_store.dart';
import '../../core/json_storage.dart';

class RewardLocalDataSource {
  final ObjectBoxStore? objectBoxStore;
  final JsonStorage? jsonStorage;

  RewardLocalDataSource(dynamic store)
    : objectBoxStore = store is ObjectBoxStore ? store : null,
      jsonStorage = store is JsonStorage ? store : null;

  Future<RewardEntity> getRewardData() async {
    try {
      if (objectBoxStore?.rewardBox != null) {
        final models = objectBoxStore!.rewardBox!.getAll();
        if (models.isNotEmpty) {
          return models.first.toEntity();
        }
      } else if (jsonStorage != null) {
        final data = await jsonStorage!.getData('reward_data');
        if (data != null) {
          return RewardModel.fromJson(data);
        }
      }
      return _getMockRewardData();
    } catch (e) {
      throw Exception('Failed to load reward data: $e');
    }
  }

  Future<void> saveRewardData(RewardEntity reward) async {
    try {
      if (objectBoxStore?.rewardBox != null) {
        objectBoxStore!.rewardBox!.removeAll();
        final model = RewardModel.fromEntity(reward);
        objectBoxStore!.rewardBox!.put(model);
      } else if (jsonStorage != null) {
        final data = RewardModel.fromEntity(reward).toJson();
        await jsonStorage!.saveData('reward_data', data);
      }
    } catch (e) {
      throw Exception('Failed to save reward data: $e');
    }
  }

  Future<void> claimDailyReward() async {
    try {
      final reward = await getRewardData();
      final updatedReward = RewardEntity(
        currentCoins: reward.currentCoins + 10,
        dailyStreak: reward.dailyStreak + 1,
        isDailyRewardAvailable: false,
        isAdAvailable: reward.isAdAvailable,
        nextRewardTime: DateTime.now().add(const Duration(hours: 24)),
        unlockedFeatures: reward.unlockedFeatures,
        transactions: [
          TransactionEntity(
            type: 'earn',
            amount: 10,
            description: 'Daily reward claimed',
            timestamp: DateTime.now(),
          ),
          ...reward.transactions,
        ],
      );
      await saveRewardData(updatedReward);
    } catch (e) {
      throw Exception('Failed to claim daily reward: $e');
    }
  }

  Future<void> watchAd() async {
    try {
      final reward = await getRewardData();
      final updatedReward = RewardEntity(
        currentCoins: reward.currentCoins + 5,
        dailyStreak: reward.dailyStreak,
        isDailyRewardAvailable: reward.isDailyRewardAvailable,
        isAdAvailable: false,
        nextRewardTime: reward.nextRewardTime,
        unlockedFeatures: reward.unlockedFeatures,
        transactions: [
          TransactionEntity(
            type: 'earn',
            amount: 5,
            description: 'Watched rewarded ad',
            timestamp: DateTime.now(),
          ),
          ...reward.transactions,
        ],
      );
      await saveRewardData(updatedReward);
    } catch (e) {
      throw Exception('Failed to watch ad: $e');
    }
  }

  Future<void> unlockFeature(String featureId, int cost) async {
    try {
      final reward = await getRewardData();
      if (reward.currentCoins >= cost) {
        final updatedFeatures = Map<String, bool>.from(reward.unlockedFeatures);
        updatedFeatures[featureId] = true;

        final updatedReward = RewardEntity(
          currentCoins: reward.currentCoins - cost,
          dailyStreak: reward.dailyStreak,
          isDailyRewardAvailable: reward.isDailyRewardAvailable,
          isAdAvailable: reward.isAdAvailable,
          nextRewardTime: reward.nextRewardTime,
          unlockedFeatures: updatedFeatures,
          transactions: [
            TransactionEntity(
              type: 'spend',
              amount: cost,
              description: 'Unlocked feature: $featureId',
              timestamp: DateTime.now(),
            ),
            ...reward.transactions,
          ],
        );
        await saveRewardData(updatedReward);
      } else {
        throw Exception('Insufficient coins');
      }
    } catch (e) {
      throw Exception('Failed to unlock feature: $e');
    }
  }

  RewardEntity _getMockRewardData() {
    return RewardEntity(
      currentCoins: 125,
      dailyStreak: 7,
      isDailyRewardAvailable: true,
      isAdAvailable: true,
      nextRewardTime: DateTime.now().add(const Duration(hours: 2)),
      unlockedFeatures: const {
        'watermark_removal': false,
        'template_minimalist': false,
        'template_corporate': false,
        'template_creative': false,
        'image_export': false,
      },
      transactions: [
        TransactionEntity(
          type: 'earn',
          amount: 10,
          description: 'Daily reward claimed',
          timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        ),
        TransactionEntity(
          type: 'earn',
          amount: 5,
          description: 'Watched rewarded ad',
          timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        ),
        TransactionEntity(
          type: 'spend',
          amount: 20,
          description: 'Unlocked Minimalist Pro template',
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
        ),
        TransactionEntity(
          type: 'earn',
          amount: 15,
          description: 'Friend joined via referral',
          timestamp: DateTime.now().subtract(const Duration(days: 2)),
        ),
      ],
    );
  }
}
