import '../entities/business_profile_entity.dart';

abstract class BusinessProfileRepository {
  Future<BusinessProfileEntity?> getBusinessProfile();
  Future<void> saveBusinessProfile(BusinessProfileEntity profile);
  Future<void> updateLogo(String logoPath);
  Future<void> updateSignature(String signaturePath);
}
