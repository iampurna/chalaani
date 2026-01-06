import '../../entities/business_profile_entity.dart';
import '../../repositories/business_profile_repository.dart';

class SaveBusinessProfileUseCase {
  final BusinessProfileRepository repository;

  SaveBusinessProfileUseCase(this.repository);

  Future<void> call(BusinessProfileEntity profile) async {
    return await repository.saveBusinessProfile(profile);
  }
}
