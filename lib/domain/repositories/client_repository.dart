import '../entities/client_entity.dart';

abstract class ClientRepository {
  Future<List<ClientEntity>> getClients();
  Future<ClientEntity> getClientById(String id);
  Future<void> createClient(ClientEntity client);
  Future<void> updateClient(ClientEntity client);
  Future<void> deleteClient(String id);
  Future<List<ClientEntity>> searchClients(String query);
  Future<List<ClientEntity>> filterClients(String filterType);
}
