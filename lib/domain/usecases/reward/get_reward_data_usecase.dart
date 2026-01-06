import '../../entities/reward_entity.dart';
import '../../repositories/reward_repository.dart';

class GetRewardDataUseCase {
  final RewardRepository repository;

  GetRewardDataUseCase(this.repository);

  Future<RewardEntity> call() async {
    return await repository.getRewardData();
  }
}
