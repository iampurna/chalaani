import '../../entities/client_entity.dart';
import '../../repositories/client_repository.dart';

class UpdateClientUseCase {
  final ClientRepository repository;

  UpdateClientUseCase(this.repository);

  Future<void> call(ClientEntity client) async {
    return await repository.updateClient(client);
  }
}
