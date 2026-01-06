import 'package:equatable/equatable.dart';

class BusinessProfileEntity extends Equatable {
  final String businessName;
  final String email;
  final String phone;
  final AddressEntity address;
  final String? logoPath;
  final String? signaturePath;
  final String currency;
  final String language;

  const BusinessProfileEntity({
    required this.businessName,
    required this.email,
    required this.phone,
    required this.address,
    this.logoPath,
    this.signaturePath,
    required this.currency,
    required this.language,
  });

  @override
  List<Object?> get props => [
    businessName,
    email,
    phone,
    address,
    logoPath,
    signaturePath,
    currency,
    language,
  ];
}

class AddressEntity extends Equatable {
  final String line1;
  final String line2;
  final String city;
  final String state;
  final String postalCode;
  final String country;

  const AddressEntity({
    required this.line1,
    required this.line2,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
  });

  @override
  List<Object?> get props => [line1, line2, city, state, postalCode, country];
}
