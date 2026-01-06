import '../datasources/invoice_local_datasource.dart';
import '../../domain/entities/invoice_entity.dart';
import '../../domain/repositories/invoice_repository.dart';

class InvoiceRepositoryImpl implements InvoiceRepository {
  final InvoiceLocalDataSource localDataSource;

  InvoiceRepositoryImpl(this.localDataSource);

  @override
  Future<List<InvoiceEntity>> getInvoices() async {
    try {
      return await localDataSource.getInvoices();
    } catch (e) {
      throw Exception('Failed to fetch invoices: ${e.toString()}');
    }
  }

  @override
  Future<InvoiceEntity> getInvoiceById(String id) async {
    try {
      final invoices = await localDataSource.getInvoices();
      return invoices.firstWhere(
        (invoice) => invoice.id == id,
        orElse: () => throw Exception('Invoice not found'),
      );
    } catch (e) {
      throw Exception('Failed to fetch invoice: ${e.toString()}');
    }
  }

  @override
  Future<void> createInvoice(InvoiceEntity invoice) async {
    try {
      await localDataSource.createInvoice(invoice);
    } catch (e) {
      throw Exception('Failed to create invoice: ${e.toString()}');
    }
  }

  @override
  Future<void> updateInvoice(InvoiceEntity invoice) async {
    try {
      await localDataSource.updateInvoice(invoice);
    } catch (e) {
      throw Exception('Failed to update invoice: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteInvoice(String id) async {
    try {
      await localDataSource.deleteInvoice(id);
    } catch (e) {
      throw Exception('Failed to delete invoice: ${e.toString()}');
    }
  }

  @override
  Future<List<InvoiceEntity>> searchInvoices(String query) async {
    try {
      final invoices = await localDataSource.getInvoices();
      return invoices
          .where(
            (invoice) =>
                invoice.invoiceNumber.toLowerCase().contains(
                  query.toLowerCase(),
                ) ||
                invoice.clientName.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    } catch (e) {
      throw Exception('Failed to search invoices: ${e.toString()}');
    }
  }

  @override
  Future<List<InvoiceEntity>> filterInvoices({
    DateTime? startDate,
    DateTime? endDate,
    List<String>? statuses,
    double? minAmount,
    double? maxAmount,
  }) async {
    try {
      final invoices = await localDataSource.getInvoices();
      return invoices.where((invoice) {
        // Date range filter
        if (startDate != null && invoice.date.isBefore(startDate)) {
          return false;
        }
        if (endDate != null && invoice.date.isAfter(endDate)) {
          return false;
        }

        // Status filter
        if (statuses != null &&
            statuses.isNotEmpty &&
            !statuses.contains(invoice.status.toLowerCase())) {
          return false;
        }

        // Amount range filter
        if (minAmount != null && invoice.amount < minAmount) {
          return false;
        }
        if (maxAmount != null && invoice.amount > maxAmount) {
          return false;
        }

        return true;
      }).toList();
    } catch (e) {
      throw Exception('Failed to filter invoices: ${e.toString()}');
    }
  }

  @override
  Future<Map<String, dynamic>> getStatistics() async {
    try {
      final invoices = await localDataSource.getInvoices();
      final totalAmount = invoices.fold<double>(
        0,
        (sum, invoice) => sum + invoice.amount,
      );
      final paidAmount = invoices
          .where((invoice) => invoice.status == 'paid')
          .fold<double>(0, (sum, invoice) => sum + invoice.amount);
      final pendingAmount = invoices
          .where((invoice) => invoice.status == 'sent')
          .fold<double>(0, (sum, invoice) => sum + invoice.amount);
      final overdueAmount = invoices
          .where((invoice) => invoice.status == 'overdue')
          .fold<double>(0, (sum, invoice) => sum + invoice.amount);

      return {
        'total': totalAmount,
        'paid': paidAmount,
        'pending': pendingAmount,
        'overdue': overdueAmount,
        'count': invoices.length,
      };
    } catch (e) {
      throw Exception('Failed to calculate statistics: ${e.toString()}');
    }
  }
}
