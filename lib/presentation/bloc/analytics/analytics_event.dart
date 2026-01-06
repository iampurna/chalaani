abstract class AnalyticsEvent {
  const AnalyticsEvent();
}

class LoadAnalytics extends AnalyticsEvent {
  final DateTime startDate;
  final DateTime endDate;
  final bool isRetry;

  const LoadAnalytics({
    required this.startDate,
    required this.endDate,
    this.isRetry = false,
  });

  @override
  List<Object?> get props => [startDate, endDate, isRetry];
}

class RefreshAnalytics extends AnalyticsEvent {
  final DateTime startDate;
  final DateTime endDate;

  const RefreshAnalytics({required this.startDate, required this.endDate});

  @override
  List<Object?> get props => [startDate, endDate];
}

class ChangeDateRange extends AnalyticsEvent {
  final DateTime startDate;
  final DateTime endDate;

  const ChangeDateRange({required this.startDate, required this.endDate});

  @override
  List<Object?> get props => [startDate, endDate];
}
