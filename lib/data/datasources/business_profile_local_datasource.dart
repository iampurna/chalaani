import '../models/business_profile_model.dart';
import '../../domain/entities/business_profile_entity.dart';
import '../../core/objectbox_store.dart';
import '../../core/json_storage.dart';

class BusinessProfileLocalDataSource {
  final ObjectBoxStore? objectBoxStore;
  final JsonStorage? jsonStorage;

  BusinessProfileLocalDataSource(dynamic store)
    : objectBoxStore = store is ObjectBoxStore ? store : null,
      jsonStorage = store is JsonStorage ? store : null;

  Future<BusinessProfileEntity?> getBusinessProfile() async {
    try {
      if (objectBoxStore?.businessProfileBox != null) {
        final models = objectBoxStore!.businessProfileBox!.getAll();
        if (models.isNotEmpty) {
          return models.first.toEntity();
        }
      } else if (jsonStorage != null) {
        final data = await jsonStorage!.getData('business_profile');
        if (data != null) {
          return BusinessProfileModel.fromJson(data);
        }
      }
      return null;
    } catch (e) {
      throw Exception('Failed to load business profile: $e');
    }
  }

  Future<void> saveBusinessProfile(BusinessProfileEntity profile) async {
    try {
      if (objectBoxStore?.businessProfileBox != null) {
        objectBoxStore!.businessProfileBox!.removeAll();
        final model = BusinessProfileModel.fromEntity(profile);
        objectBoxStore!.businessProfileBox!.put(model);
      } else if (jsonStorage != null) {
        final data = BusinessProfileModel.fromEntity(profile).toJson();
        await jsonStorage!.saveData('business_profile', data);
      }
    } catch (e) {
      throw Exception('Failed to save business profile: $e');
    }
  }

  Future<void> updateLogo(String logoPath) async {
    try {
      final profile = await getBusinessProfile();
      if (profile != null) {
        final updatedProfile = BusinessProfileEntity(
          businessName: profile.businessName,
          email: profile.email,
          phone: profile.phone,
          address: profile.address,
          logoPath: logoPath,
          signaturePath: profile.signaturePath,
          currency: profile.currency,
          language: profile.language,
        );
        await saveBusinessProfile(updatedProfile);
      }
    } catch (e) {
      throw Exception('Failed to update logo: $e');
    }
  }

  Future<void> updateSignature(String signaturePath) async {
    try {
      final profile = await getBusinessProfile();
      if (profile != null) {
        final updatedProfile = BusinessProfileEntity(
          businessName: profile.businessName,
          email: profile.email,
          phone: profile.phone,
          address: profile.address,
          logoPath: profile.logoPath,
          signaturePath: signaturePath,
          currency: profile.currency,
          language: profile.language,
        );
        await saveBusinessProfile(updatedProfile);
      }
    } catch (e) {
      throw Exception('Failed to update signature: $e');
    }
  }
}
