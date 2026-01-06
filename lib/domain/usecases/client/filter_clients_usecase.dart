import '../../entities/client_entity.dart';
import '../../repositories/client_repository.dart';

class FilterClientsUseCase {
  final ClientRepository repository;

  FilterClientsUseCase(this.repository);

  Future<List<ClientEntity>> call(String filterType) async {
    return await repository.filterClients(filterType);
  }
}
