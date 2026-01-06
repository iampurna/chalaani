import '../../entities/invoice_entity.dart';
import '../../repositories/invoice_repository.dart';

class FilterInvoicesUseCase {
  final InvoiceRepository repository;

  FilterInvoicesUseCase(this.repository);

  Future<List<InvoiceEntity>> call({
    DateTime? startDate,
    DateTime? endDate,
    List<String>? statuses,
    double? minAmount,
    double? maxAmount,
  }) async {
    return await repository.filterInvoices(
      startDate: startDate,
      endDate: endDate,
      statuses: statuses,
      minAmount: minAmount,
      maxAmount: maxAmount,
    );
  }
}
