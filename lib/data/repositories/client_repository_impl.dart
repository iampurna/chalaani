import '../../domain/entities/client_entity.dart';
import '../../domain/repositories/client_repository.dart';
import '../datasources/client_local_datasource.dart';

class ClientRepositoryImpl implements ClientRepository {
  final ClientLocalDataSource localDataSource;

  ClientRepositoryImpl(this.localDataSource);

  @override
  Future<List<ClientEntity>> getClients() async {
    try {
      return await localDataSource.getClients();
    } catch (e) {
      throw Exception('Failed to fetch clients: ${e.toString()}');
    }
  }

  @override
  Future<ClientEntity> getClientById(String id) async {
    try {
      final clients = await localDataSource.getClients();
      return clients.firstWhere(
        (client) => client.id == id,
        orElse: () => throw Exception('Client not found'),
      );
    } catch (e) {
      throw Exception('Failed to fetch client: ${e.toString()}');
    }
  }

  @override
  Future<void> createClient(ClientEntity client) async {
    try {
      await localDataSource.createClient(client);
    } catch (e) {
      throw Exception('Failed to create client: ${e.toString()}');
    }
  }

  @override
  Future<void> updateClient(ClientEntity client) async {
    try {
      await localDataSource.updateClient(client);
    } catch (e) {
      throw Exception('Failed to update client: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteClient(String id) async {
    try {
      await localDataSource.deleteClient(id);
    } catch (e) {
      throw Exception('Failed to delete client: ${e.toString()}');
    }
  }

  @override
  Future<List<ClientEntity>> searchClients(String query) async {
    try {
      final clients = await localDataSource.getClients();
      return clients
          .where(
            (client) =>
                client.name.toLowerCase().contains(query.toLowerCase()) ||
                client.email.toLowerCase().contains(query.toLowerCase()) ||
                client.company.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    } catch (e) {
      throw Exception('Failed to search clients: ${e.toString()}');
    }
  }

  @override
  Future<List<ClientEntity>> filterClients(String filterType) async {
    try {
      final clients = await localDataSource.getClients();
      switch (filterType) {
        case 'active':
          return clients.where((c) => c.status == 'active').toList();
        case 'overdue':
          return clients.where((c) => c.status == 'overdue').toList();
        default:
          return clients;
      }
    } catch (e) {
      throw Exception('Failed to filter clients: ${e.toString()}');
    }
  }
}
