import '../entities/invoice_entity.dart';

abstract class InvoiceRepository {
  Future<List<InvoiceEntity>> getInvoices();
  Future<InvoiceEntity> getInvoiceById(String id);
  Future<void> createInvoice(InvoiceEntity invoice);
  Future<void> updateInvoice(InvoiceEntity invoice);
  Future<void> deleteInvoice(String id);
  Future<List<InvoiceEntity>> searchInvoices(String query);
  Future<Map<String, dynamic>> getStatistics();
  Future<List<InvoiceEntity>> filterInvoices({
    DateTime? startDate,
    DateTime? endDate,
    List<String>? statuses,
    double? minAmount,
    double? maxAmount,
  });
}
