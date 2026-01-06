import '../../repositories/invoice_repository.dart';

class GetStatisticsUseCase {
  final InvoiceRepository repository;

  GetStatisticsUseCase(this.repository);

  Future<Map<String, dynamic>> call() async {
    return await repository.getStatistics();
  }
}
