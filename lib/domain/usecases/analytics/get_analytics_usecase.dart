import '../../entities/analytics_entity.dart';
import '../../repositories/analytics_repository.dart';

class GetAnalyticsUseCase {
  final AnalyticsRepository repository;

  GetAnalyticsUseCase(this.repository);

  Future<AnalyticsEntity> call({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    return await repository.getAnalytics(
      startDate: startDate,
      endDate: endDate,
    );
  }
}
