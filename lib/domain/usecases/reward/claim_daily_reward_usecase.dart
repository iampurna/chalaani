import '../../repositories/reward_repository.dart';

class ClaimDailyRewardUseCase {
  final RewardRepository repository;

  ClaimDailyRewardUseCase(this.repository);

  Future<void> call() async {
    return await repository.claimDailyReward();
  }
}
