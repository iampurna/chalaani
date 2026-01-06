import 'package:equatable/equatable.dart';

class AnalyticsEntity extends Equatable {
  final Map<String, double> revenueTrends;
  final Map<String, double> monthlyEarnings;
  final Map<String, double> paymentPatterns;
  final double totalRevenue;
  final double averageInvoiceValue;
  final double conversionRate;
  final int clientGrowth;
  final List<TopClientEntity> topClients;
  final List<PopularServiceEntity> popularServices;
  final Map<String, double> seasonalTrends;

  const AnalyticsEntity({
    required this.revenueTrends,
    required this.monthlyEarnings,
    required this.paymentPatterns,
    required this.totalRevenue,
    required this.averageInvoiceValue,
    required this.conversionRate,
    required this.clientGrowth,
    required this.topClients,
    required this.popularServices,
    required this.seasonalTrends,
  });

  @override
  List<Object?> get props => [
    revenueTrends,
    monthlyEarnings,
    paymentPatterns,
    totalRevenue,
    averageInvoiceValue,
    conversionRate,
    clientGrowth,
    topClients,
    popularServices,
    seasonalTrends,
  ];
}

class TopClientEntity extends Equatable {
  final String clientName;
  final double totalAmount;
  final int invoiceCount;

  const TopClientEntity({
    required this.clientName,
    required this.totalAmount,
    required this.invoiceCount,
  });

  @override
  List<Object?> get props => [clientName, totalAmount, invoiceCount];
}

class PopularServiceEntity extends Equatable {
  final String serviceName;
  final int count;
  final double totalRevenue;

  const PopularServiceEntity({
    required this.serviceName,
    required this.count,
    required this.totalRevenue,
  });

  @override
  List<Object?> get props => [serviceName, count, totalRevenue];
}
