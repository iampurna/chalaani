import 'package:equatable/equatable.dart';

import '../../../domain/entities/business_profile_entity.dart';

abstract class BusinessProfileState extends Equatable {
  const BusinessProfileState();

  @override
  List<Object?> get props => [];
}

class BusinessProfileInitial extends BusinessProfileState {}

class BusinessProfileLoading extends BusinessProfileState {}

class BusinessProfileLoaded extends BusinessProfileState {
  final BusinessProfileEntity? profile;

  const BusinessProfileLoaded(this.profile);

  @override
  List<Object?> get props => [profile];
}

class BusinessProfileError extends BusinessProfileState {
  final String message;

  const BusinessProfileError(this.message);

  @override
  List<Object?> get props => [message];
}

class BusinessProfileOperationSuccess extends BusinessProfileState {
  final String message;

  const BusinessProfileOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}
