import '../../repositories/reward_repository.dart';

class UnlockFeatureUseCase {
  final RewardRepository repository;

  UnlockFeatureUseCase(this.repository);

  Future<void> call(String featureId, int cost) async {
    return await repository.unlockFeature(featureId, cost);
  }
}
