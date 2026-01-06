import 'package:equatable/equatable.dart';

import '../../../domain/entities/business_profile_entity.dart';

abstract class BusinessProfileEvent extends Equatable {
  const BusinessProfileEvent();

  @override
  List<Object?> get props => [];
}

class LoadBusinessProfile extends BusinessProfileEvent {}

class SaveBusinessProfile extends BusinessProfileEvent {
  final BusinessProfileEntity profile;

  const SaveBusinessProfile(this.profile);

  @override
  List<Object?> get props => [profile];
}

class UpdateLogo extends BusinessProfileEvent {
  final String logoPath;

  const UpdateLogo(this.logoPath);

  @override
  List<Object?> get props => [logoPath];
}

class UpdateSignature extends BusinessProfileEvent {
  final String signaturePath;

  const UpdateSignature(this.signaturePath);

  @override
  List<Object?> get props => [signaturePath];
}
