import '../../domain/entities/business_profile_entity.dart';

class BusinessProfileModel extends BusinessProfileEntity {
  final String businessName;

  final String email;

  final String phone;

  final String addressLine1;

  final String addressLine2;

  final String addressCity;

  final String addressState;

  final String addressPostalCode;

  final String addressCountry;

  final String? logoPath;

  final String? signaturePath;

  final String currency;

  final String language;

  BusinessProfileModel({
    required this.businessName,
    required this.email,
    required this.phone,
    required this.addressLine1,
    required this.addressLine2,
    required this.addressCity,
    required this.addressState,
    required this.addressPostalCode,
    required this.addressCountry,
    this.logoPath,
    this.signaturePath,
    required this.currency,
    required this.language,
  }) : super(
         businessName: businessName,
         email: email,
         phone: phone,
         address: AddressEntity(
           line1: addressLine1,
           line2: addressLine2,
           city: addressCity,
           state: addressState,
           postalCode: addressPostalCode,
           country: addressCountry,
         ),
         logoPath: logoPath,
         signaturePath: signaturePath,
         currency: currency,
         language: language,
       );

  factory BusinessProfileModel.fromJson(Map<String, dynamic> json) {
    final address = json['address'] as Map<String, dynamic>;
    return BusinessProfileModel(
      businessName: json['businessName'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      addressLine1: address['line1'] as String,
      addressLine2: address['line2'] as String,
      addressCity: address['city'] as String,
      addressState: address['state'] as String,
      addressPostalCode: address['postalCode'] as String,
      addressCountry: address['country'] as String,
      logoPath: json['logoPath'] as String?,
      signaturePath: json['signaturePath'] as String?,
      currency: json['currency'] as String,
      language: json['language'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'businessName': businessName,
      'email': email,
      'phone': phone,
      'address': {
        'line1': addressLine1,
        'line2': addressLine2,
        'city': addressCity,
        'state': addressState,
        'postalCode': addressPostalCode,
        'country': addressCountry,
      },
      'logoPath': logoPath,
      'signaturePath': signaturePath,
      'currency': currency,
      'language': language,
    };
  }

  factory BusinessProfileModel.fromEntity(BusinessProfileEntity entity) {
    return BusinessProfileModel(
      businessName: entity.businessName,
      email: entity.email,
      phone: entity.phone,
      addressLine1: entity.address.line1,
      addressLine2: entity.address.line2,
      addressCity: entity.address.city,
      addressState: entity.address.state,
      addressPostalCode: entity.address.postalCode,
      addressCountry: entity.address.country,
      logoPath: entity.logoPath,
      signaturePath: entity.signaturePath,
      currency: entity.currency,
      language: entity.language,
    );
  }

  BusinessProfileEntity toEntity() => this;
}
