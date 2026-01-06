import '../../domain/entities/business_profile_entity.dart';
import '../../domain/repositories/business_profile_repository.dart';
import '../datasources/business_profile_local_datasource.dart';
import '../models/business_profile_model.dart';

class BusinessProfileRepositoryImpl implements BusinessProfileRepository {
  final BusinessProfileLocalDataSource localDataSource;

  BusinessProfileRepositoryImpl(this.localDataSource);

  @override
  Future<BusinessProfileEntity?> getBusinessProfile() async {
    return await localDataSource.getBusinessProfile();
  }

  @override
  Future<void> saveBusinessProfile(BusinessProfileEntity profile) async {
    final profileModel = BusinessProfileModel(
      businessName: profile.businessName,
      email: profile.email,
      phone: profile.phone,
      addressLine1: profile.address.line1,
      addressLine2: profile.address.line2,
      addressCity: profile.address.city,
      addressState: profile.address.state,
      addressPostalCode: profile.address.postalCode,
      addressCountry: profile.address.country,
      logoPath: profile.logoPath,
      signaturePath: profile.signaturePath,
      currency: profile.currency,
      language: profile.language,
    );
    await localDataSource.saveBusinessProfile(profileModel);
  }

  @override
  Future<void> updateLogo(String logoPath) async {
    await localDataSource.updateLogo(logoPath);
  }

  @override
  Future<void> updateSignature(String signaturePath) async {
    await localDataSource.updateSignature(signaturePath);
  }
}
