import 'package:intl/intl.dart';

import '../../core/json_storage.dart';
import '../../domain/entities/invoice_entity.dart';
import '../models/analytics_model.dart';
import '../models/invoice_model.dart';

class AnalyticsLocalDataSource {
  final JsonStorage jsonStorage;

  AnalyticsLocalDataSource(this.jsonStorage);

  Future<AnalyticsModel> getAnalytics({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final invoicesData = await jsonStorage.getList('invoices');
      final List<InvoiceModel> allInvoices = (invoicesData as List? ?? [])
          .map(
            (json) => InvoiceModel.fromEntity(
              InvoiceEntity(
                id: json['id'],
                invoiceNumber: json['invoiceNumber'],
                clientName: json['clientName'],
                clientAvatar: json['clientAvatar'],
                semanticLabel: json['semanticLabel'],
                amount: json['amount'],
                status: json['status'],
                date: DateTime.parse(json['date']),
                dueDate: DateTime.parse(json['dueDate']),
                currency: json['currency'],
                lineItems: (json['lineItems'] as List? ?? [])
                    .map(
                      (item) => LineItemEntity(
                        description: item['description'],
                        quantity: item['quantity'],
                        rate: item['rate'],
                      ),
                    )
                    .toList(),
                taxEnabled: json['taxEnabled'],
                taxPercentage: json['taxPercentage'],
                notes: json['notes'],
              ),
            ),
          )
          .toList()
          .cast<InvoiceModel>();

      // Filter invoices by date range
      final filteredInvoices = allInvoices.where((invoice) {
        return invoice.date.isAfter(
              startDate.subtract(const Duration(days: 1)),
            ) &&
            invoice.date.isBefore(endDate.add(const Duration(days: 1)));
      }).toList();

      // Calculate revenue trends (daily aggregation)
      final revenueTrends = <String, double>{};
      for (var invoice in filteredInvoices) {
        if (invoice.status == 'paid') {
          final dateKey = DateFormat('yyyy-MM-dd').format(invoice.date);
          revenueTrends[dateKey] =
              (revenueTrends[dateKey] ?? 0.0) + invoice.amount;
        }
      }

      // Calculate monthly earnings
      final monthlyEarnings = <String, double>{};
      for (var invoice in filteredInvoices) {
        if (invoice.status == 'paid') {
          final monthKey = DateFormat('MMM yyyy').format(invoice.date);
          monthlyEarnings[monthKey] =
              (monthlyEarnings[monthKey] ?? 0.0) + invoice.amount;
        }
      }

      // Calculate payment patterns (by status)
      final paymentPatterns = <String, double>{
        'paid': 0.0,
        'sent': 0.0,
        'overdue': 0.0,
        'draft': 0.0,
      };
      for (var invoice in filteredInvoices) {
        paymentPatterns[invoice.status] =
            (paymentPatterns[invoice.status] ?? 0.0) + invoice.amount;
      }

      // Calculate key metrics
      final totalRevenue = filteredInvoices
          .where((i) => i.status == 'paid')
          .fold<double>(0.0, (sum, invoice) => sum + invoice.amount);

      final averageInvoiceValue = filteredInvoices.isNotEmpty
          ? filteredInvoices.fold<double>(
                  0.0,
                  (sum, invoice) => sum + invoice.amount,
                ) /
                filteredInvoices.length
          : 0.0;

      final paidCount = filteredInvoices
          .where((i) => i.status == 'paid')
          .length;
      final conversionRate = filteredInvoices.isNotEmpty
          ? (paidCount / filteredInvoices.length) * 100
          : 0.0;

      // Calculate client growth (compare with previous period)
      final periodDuration = endDate.difference(startDate);
      final previousStartDate = startDate.subtract(periodDuration);
      final previousEndDate = startDate;

      final previousInvoices = allInvoices.where((invoice) {
        return invoice.date.isAfter(
              previousStartDate.subtract(const Duration(days: 1)),
            ) &&
            invoice.date.isBefore(previousEndDate.add(const Duration(days: 1)));
      }).toList();

      final currentClients = filteredInvoices.map((i) => i.clientName).toSet();
      final previousClients = previousInvoices.map((i) => i.clientName).toSet();
      final clientGrowth = currentClients.length - previousClients.length;

      // Calculate top clients
      final clientRevenue = <String, Map<String, dynamic>>{};
      for (var invoice in filteredInvoices) {
        if (invoice.status == 'paid') {
          if (!clientRevenue.containsKey(invoice.clientName)) {
            clientRevenue[invoice.clientName] = {
              'totalAmount': 0.0,
              'invoiceCount': 0,
            };
          }
          clientRevenue[invoice.clientName]!['totalAmount'] =
              (clientRevenue[invoice.clientName]!['totalAmount'] as double) +
              invoice.amount;
          clientRevenue[invoice.clientName]!['invoiceCount'] =
              (clientRevenue[invoice.clientName]!['invoiceCount'] as int) + 1;
        }
      }

      final topClients =
          clientRevenue.entries
              .map(
                (e) => TopClientModel(
                  clientName: e.key,
                  totalAmount: e.value['totalAmount'] as double,
                  invoiceCount: e.value['invoiceCount'] as int,
                ),
              )
              .toList()
            ..sort((a, b) => b.totalAmount.compareTo(a.totalAmount));

      // Calculate popular services (from line items)
      final serviceRevenue = <String, Map<String, dynamic>>{};
      for (var invoice in filteredInvoices) {
        if (invoice.status == 'paid') {
          for (var item in invoice.lineItems) {
            if (!serviceRevenue.containsKey(item.description)) {
              serviceRevenue[item.description] = {
                'count': 0,
                'totalRevenue': 0.0,
              };
            }
            serviceRevenue[item.description]!['count'] =
                (serviceRevenue[item.description]!['count'] as int) + 1;
            serviceRevenue[item.description]!['totalRevenue'] =
                (serviceRevenue[item.description]!['totalRevenue'] as double) +
                (item.quantity * item.rate);
          }
        }
      }

      final popularServices =
          serviceRevenue.entries
              .map(
                (e) => PopularServiceModel(
                  serviceName: e.key,
                  count: e.value['count'] as int,
                  totalRevenue: e.value['totalRevenue'] as double,
                ),
              )
              .toList()
            ..sort((a, b) => b.totalRevenue.compareTo(a.totalRevenue));

      // Calculate seasonal trends (by month)
      final seasonalTrends = <String, double>{};
      for (var invoice in filteredInvoices) {
        if (invoice.status == 'paid') {
          final monthKey = DateFormat('MMM').format(invoice.date);
          seasonalTrends[monthKey] =
              (seasonalTrends[monthKey] ?? 0.0) + invoice.amount;
        }
      }

      return AnalyticsModel(
        revenueTrends: revenueTrends,
        monthlyEarnings: monthlyEarnings,
        paymentPatterns: paymentPatterns,
        totalRevenue: totalRevenue,
        averageInvoiceValue: averageInvoiceValue,
        conversionRate: conversionRate,
        clientGrowth: clientGrowth,
        topClients: topClients.take(5).toList(),
        popularServices: popularServices.take(5).toList(),
        seasonalTrends: seasonalTrends,
      );
    } catch (e) {
      throw Exception('Failed to calculate analytics: ${e.toString()}');
    }
  }
}
