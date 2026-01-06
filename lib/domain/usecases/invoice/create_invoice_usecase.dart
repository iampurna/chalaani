import '../../entities/invoice_entity.dart';
import '../../repositories/invoice_repository.dart';

class CreateInvoiceUseCase {
  final InvoiceRepository repository;

  CreateInvoiceUseCase(this.repository);

  Future<void> call(InvoiceEntity invoice) async {
    return await repository.createInvoice(invoice);
  }
}
