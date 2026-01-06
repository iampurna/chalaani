import '../../entities/invoice_entity.dart';
import '../../repositories/invoice_repository.dart';

class SearchInvoicesUseCase {
  final InvoiceRepository repository;

  SearchInvoicesUseCase(this.repository);

  Future<List<InvoiceEntity>> call(String query) async {
    return await repository.searchInvoices(query);
  }
}
