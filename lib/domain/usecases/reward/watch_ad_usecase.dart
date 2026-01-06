import '../../repositories/reward_repository.dart';

class WatchAdUseCase {
  final RewardRepository repository;

  WatchAdUseCase(this.repository);

  Future<void> call() async {
    return await repository.watchAd();
  }
}
