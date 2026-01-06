import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../domain/usecases/analytics/get_analytics_usecase.dart';
import './analytics_event.dart';
import './analytics_state.dart';

class AnalyticsBloc extends Bloc<AnalyticsEvent, AnalyticsState> {
  final GetAnalyticsUseCase getAnalyticsUseCase;

  static const int _maxRetries = 3;
  static const Duration _timeout = Duration(seconds: 10);
  static const Duration _retryDelay = Duration(seconds: 2);

  AnalyticsBloc({required this.getAnalyticsUseCase})
    : super(AnalyticsInitial()) {
    on<LoadAnalytics>(_onLoadAnalytics);
    on<RefreshAnalytics>(_onRefreshAnalytics);
    on<ChangeDateRange>(_onChangeDateRange);
  }

  Future<void> _onLoadAnalytics(
    LoadAnalytics event,
    Emitter<AnalyticsState> emit,
  ) async {
    if (!event.isRetry) {
      emit(AnalyticsLoading());
    }

    int retryCount = 0;

    while (retryCount < _maxRetries) {
      try {
        final analytics = await getAnalyticsUseCase
            .call(startDate: event.startDate, endDate: event.endDate)
            .timeout(_timeout);

        emit(
          AnalyticsLoaded(
            analytics: analytics,
            startDate: event.startDate,
            endDate: event.endDate,
          ),
        );
        return;
      } on TimeoutException {
        retryCount++;
        if (retryCount >= _maxRetries) {
          emit(
            AnalyticsError(
              'Request timed out. Please check your connection.',
              canRetry: true,
              onRetry: () => add(
                LoadAnalytics(
                  startDate: event.startDate,
                  endDate: event.endDate,
                  isRetry: true,
                ),
              ),
            ),
          );
          return;
        }
        await Future.delayed(_retryDelay);
      } catch (e) {
        retryCount++;
        if (retryCount >= _maxRetries) {
          emit(
            AnalyticsError(
              'Failed to load analytics: ${e.toString()}',
              canRetry: true,
              onRetry: () => add(
                LoadAnalytics(
                  startDate: event.startDate,
                  endDate: event.endDate,
                  isRetry: true,
                ),
              ),
            ),
          );
          return;
        }
        await Future.delayed(_retryDelay);
      }
    }
  }

  Future<void> _onRefreshAnalytics(
    RefreshAnalytics event,
    Emitter<AnalyticsState> emit,
  ) async {
    try {
      final analytics = await getAnalyticsUseCase
          .call(startDate: event.startDate, endDate: event.endDate)
          .timeout(_timeout);

      emit(
        AnalyticsLoaded(
          analytics: analytics,
          startDate: event.startDate,
          endDate: event.endDate,
        ),
      );
    } catch (e) {
      emit(
        AnalyticsError(
          'Failed to refresh analytics: ${e.toString()}',
          canRetry: true,
          onRetry: () => add(
            RefreshAnalytics(
              startDate: event.startDate,
              endDate: event.endDate,
            ),
          ),
        ),
      );
    }
  }

  Future<void> _onChangeDateRange(
    ChangeDateRange event,
    Emitter<AnalyticsState> emit,
  ) async {
    emit(AnalyticsLoading());

    try {
      final analytics = await getAnalyticsUseCase
          .call(startDate: event.startDate, endDate: event.endDate)
          .timeout(_timeout);

      emit(
        AnalyticsLoaded(
          analytics: analytics,
          startDate: event.startDate,
          endDate: event.endDate,
        ),
      );
    } catch (e) {
      emit(
        AnalyticsError(
          'Failed to load analytics: ${e.toString()}',
          canRetry: true,
          onRetry: () => add(
            LoadAnalytics(
              startDate: event.startDate,
              endDate: event.endDate,
              isRetry: true,
            ),
          ),
        ),
      );
    }
  }
}
