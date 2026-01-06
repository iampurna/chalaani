import '../../../domain/entities/analytics_entity.dart';

abstract class AnalyticsState {
  const AnalyticsState();
}

class AnalyticsInitial extends AnalyticsState {}

class AnalyticsLoading extends AnalyticsState {}

class AnalyticsLoaded extends AnalyticsState {
  final AnalyticsEntity analytics;
  final DateTime startDate;
  final DateTime endDate;

  const AnalyticsLoaded({
    required this.analytics,
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object?> get props => [analytics, startDate, endDate];
}

class AnalyticsError extends AnalyticsState {
  final String message;
  final bool canRetry;
  final void Function()? onRetry;

  const AnalyticsError(this.message, {this.canRetry = false, this.onRetry});

  @override
  List<Object?> get props => [message, canRetry];
}
