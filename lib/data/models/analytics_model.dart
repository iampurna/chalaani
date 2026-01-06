import '../../domain/entities/analytics_entity.dart';

class AnalyticsModel extends AnalyticsEntity {
  const AnalyticsModel({
    required super.revenueTrends,
    required super.monthlyEarnings,
    required super.paymentPatterns,
    required super.totalRevenue,
    required super.averageInvoiceValue,
    required super.conversionRate,
    required super.clientGrowth,
    required super.topClients,
    required super.popularServices,
    required super.seasonalTrends,
  });

  factory AnalyticsModel.fromJson(Map<String, dynamic> json) {
    return AnalyticsModel(
      revenueTrends: Map<String, double>.from(json['revenueTrends'] ?? {}),
      monthlyEarnings: Map<String, double>.from(json['monthlyEarnings'] ?? {}),
      paymentPatterns: Map<String, double>.from(json['paymentPatterns'] ?? {}),
      totalRevenue: (json['totalRevenue'] ?? 0.0).toDouble(),
      averageInvoiceValue: (json['averageInvoiceValue'] ?? 0.0).toDouble(),
      conversionRate: (json['conversionRate'] ?? 0.0).toDouble(),
      clientGrowth: json['clientGrowth'] ?? 0,
      topClients: (json['topClients'] as List? ?? [])
          .map((e) => TopClientModel.fromJson(e))
          .toList(),
      popularServices: (json['popularServices'] as List? ?? [])
          .map((e) => PopularServiceModel.fromJson(e))
          .toList(),
      seasonalTrends: Map<String, double>.from(json['seasonalTrends'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'revenueTrends': revenueTrends,
      'monthlyEarnings': monthlyEarnings,
      'paymentPatterns': paymentPatterns,
      'totalRevenue': totalRevenue,
      'averageInvoiceValue': averageInvoiceValue,
      'conversionRate': conversionRate,
      'clientGrowth': clientGrowth,
      'topClients': topClients
          .map((e) => (e as TopClientModel).toJson())
          .toList(),
      'popularServices': popularServices
          .map((e) => (e as PopularServiceModel).toJson())
          .toList(),
      'seasonalTrends': seasonalTrends,
    };
  }
}

class TopClientModel extends TopClientEntity {
  const TopClientModel({
    required super.clientName,
    required super.totalAmount,
    required super.invoiceCount,
  });

  factory TopClientModel.fromJson(Map<String, dynamic> json) {
    return TopClientModel(
      clientName: json['clientName'] ?? '',
      totalAmount: (json['totalAmount'] ?? 0.0).toDouble(),
      invoiceCount: json['invoiceCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'clientName': clientName,
      'totalAmount': totalAmount,
      'invoiceCount': invoiceCount,
    };
  }
}

class PopularServiceModel extends PopularServiceEntity {
  const PopularServiceModel({
    required super.serviceName,
    required super.count,
    required super.totalRevenue,
  });

  factory PopularServiceModel.fromJson(Map<String, dynamic> json) {
    return PopularServiceModel(
      serviceName: json['serviceName'] ?? '',
      count: json['count'] ?? 0,
      totalRevenue: (json['totalRevenue'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'serviceName': serviceName,
      'count': count,
      'totalRevenue': totalRevenue,
    };
  }
}
