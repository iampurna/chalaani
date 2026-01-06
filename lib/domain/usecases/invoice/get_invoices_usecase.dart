import '../../entities/invoice_entity.dart';
import '../../repositories/invoice_repository.dart';

class GetInvoicesUseCase {
  final InvoiceRepository repository;

  GetInvoicesUseCase(this.repository);

  Future<List<InvoiceEntity>> call() async {
    return await repository.getInvoices();
  }
}
