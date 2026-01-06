import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/business_profile/get_business_profile_usecase.dart';
import '../../../domain/usecases/business_profile/save_business_profile_usecase.dart';
import './business_profile_event.dart';
import './business_profile_state.dart';

class BusinessProfileBloc
    extends Bloc<BusinessProfileEvent, BusinessProfileState> {
  final GetBusinessProfileUseCase getBusinessProfileUseCase;
  final SaveBusinessProfileUseCase saveBusinessProfileUseCase;

  BusinessProfileBloc({
    required this.getBusinessProfileUseCase,
    required this.saveBusinessProfileUseCase,
  }) : super(BusinessProfileInitial()) {
    on<LoadBusinessProfile>(_onLoadBusinessProfile);
    on<SaveBusinessProfile>(_onSaveBusinessProfile);
  }

  Future<void> _onLoadBusinessProfile(
    LoadBusinessProfile event,
    Emitter<BusinessProfileState> emit,
  ) async {
    emit(BusinessProfileLoading());
    try {
      final profile = await getBusinessProfileUseCase();
      emit(BusinessProfileLoaded(profile));
    } catch (e) {
      emit(BusinessProfileError(e.toString()));
    }
  }

  Future<void> _onSaveBusinessProfile(
    SaveBusinessProfile event,
    Emitter<BusinessProfileState> emit,
  ) async {
    try {
      await saveBusinessProfileUseCase(event.profile);
      emit(
        const BusinessProfileOperationSuccess(
          'Business profile saved successfully',
        ),
      );
      add(LoadBusinessProfile());
    } catch (e) {
      emit(BusinessProfileError(e.toString()));
    }
  }
}
