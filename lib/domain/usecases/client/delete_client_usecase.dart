import '../../repositories/client_repository.dart';

class DeleteClientUseCase {
  final ClientRepository repository;

  DeleteClientUseCase(this.repository);

  Future<void> call(String id) async {
    return await repository.deleteClient(id);
  }
}
