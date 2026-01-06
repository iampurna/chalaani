import '../../entities/business_profile_entity.dart';
import '../../repositories/business_profile_repository.dart';

class GetBusinessProfileUseCase {
  final BusinessProfileRepository repository;

  GetBusinessProfileUseCase(this.repository);

  Future<BusinessProfileEntity?> call() async {
    return await repository.getBusinessProfile();
  }
}
