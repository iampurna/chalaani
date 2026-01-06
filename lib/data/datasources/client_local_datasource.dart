import '../models/client_model.dart';
import '../../domain/entities/client_entity.dart';
import '../../core/json_storage.dart';

class ClientLocalDataSource {
  final JsonStorage jsonStorage;

  ClientLocalDataSource(this.jsonStorage);

  Future<List<ClientEntity>> getClients() async {
    try {
      final data = await jsonStorage.getList('clients');
      if (data != null && data.isNotEmpty) {
        return data.map((json) => ClientModel.fromJson(json)).toList();
      }
      return _getMockClients();
    } catch (e) {
      throw Exception('Failed to load clients: $e');
    }
  }

  Future<void> saveClients(List<ClientEntity> clients) async {
    try {
      final data = clients
          .map((client) => ClientModel.fromEntity(client).toJson())
          .toList();
      await jsonStorage.saveList('clients', data);
    } catch (e) {
      throw Exception('Failed to save clients: $e');
    }
  }

  Future<ClientEntity> getClientById(String id) async {
    try {
      final clients = await getClients();
      return clients.firstWhere((client) => client.id == id);
    } catch (e) {
      throw Exception('Failed to get client: $e');
    }
  }

  Future<void> createClient(ClientEntity client) async {
    try {
      final clients = await getClients();
      clients.add(client);
      await saveClients(clients);
    } catch (e) {
      throw Exception('Failed to create client: $e');
    }
  }

  Future<void> updateClient(ClientEntity client) async {
    try {
      final clients = await getClients();
      final index = clients.indexWhere((c) => c.id == client.id);
      if (index != -1) {
        clients[index] = client;
        await saveClients(clients);
      } else {
        throw Exception('Client not found');
      }
    } catch (e) {
      throw Exception('Failed to update client: $e');
    }
  }

  Future<void> deleteClient(String id) async {
    try {
      final clients = await getClients();
      clients.removeWhere((client) => client.id == id);
      await saveClients(clients);
    } catch (e) {
      throw Exception('Failed to delete client: $e');
    }
  }

  List<ClientEntity> _getMockClients() {
    return [
      ClientEntity(
        id: '1',
        name: 'Sarah Johnson',
        company: 'Tech Innovations Inc.',
        email: 'sarah.johnson@techinnovations.com',
        phone: '+1 (555) 123-4567',
        address: '123 Silicon Valley Blvd, San Francisco, CA 94105',
        totalBilled: 45750.00,
        currency: r'$',
        invoiceCount: 12,
        lastInvoiceDate: DateTime(2025, 12, 15),
        status: 'active',
        avatar:
            'https://img.rocket.new/generatedImages/rocket_gen_img_14da91c34-1763294780479.png',
        semanticLabel:
            'Professional headshot of a woman with shoulder-length brown hair wearing a navy blazer',
        addedDate: DateTime(2024, 3, 10),
      ),
      ClientEntity(
        id: '2',
        name: 'Michael Chen',
        company: 'Global Solutions Ltd.',
        email: 'm.chen@globalsolutions.com',
        phone: '+1 (555) 234-5678',
        address: '456 Business Park Dr, New York, NY 10001',
        totalBilled: 67890.00,
        currency: r'$',
        invoiceCount: 18,
        lastInvoiceDate: DateTime(2025, 12, 20),
        status: 'active',
        avatar:
            'https://img.rocket.new/generatedImages/rocket_gen_img_1455e6369-1763293515764.png',
        semanticLabel:
            'Professional headshot of an Asian man with short black hair wearing a gray suit',
        addedDate: DateTime(2024, 1, 15),
      ),
      ClientEntity(
        id: '3',
        name: 'Emily Rodriguez',
        company: 'Creative Studios',
        email: 'emily.r@creativestudios.com',
        phone: '+1 (555) 345-6789',
        address: '789 Design Ave, Los Angeles, CA 90001',
        totalBilled: 32450.00,
        currency: r'$',
        invoiceCount: 9,
        lastInvoiceDate: DateTime(2025, 11, 28),
        status: 'overdue',
        avatar:
            'https://img.rocket.new/generatedImages/rocket_gen_img_162a57531-1763296100992.png',
        semanticLabel:
            'Professional headshot of a Hispanic woman with long dark hair wearing a white blouse',
        addedDate: DateTime(2024, 5, 20),
      ),
      ClientEntity(
        id: '4',
        name: 'David Thompson',
        company: '',
        email: 'david.thompson@email.com',
        phone: '+1 (555) 456-7890',
        address: '321 Main Street, Boston, MA 02101',
        totalBilled: 18900.00,
        currency: r'$',
        invoiceCount: 6,
        lastInvoiceDate: DateTime(2025, 12, 10),
        status: 'active',
        avatar:
            'https://img.rocket.new/generatedImages/rocket_gen_img_12152daa9-1763295597331.png',
        semanticLabel:
            'Professional headshot of a man with short blonde hair wearing a blue shirt',
        addedDate: DateTime(2024, 7, 5),
      ),
      ClientEntity(
        id: '5',
        name: 'Aisha Patel',
        company: 'Digital Marketing Pro',
        email: 'aisha@digitalmarketingpro.com',
        phone: '+1 (555) 567-8901',
        address: '654 Commerce Blvd, Chicago, IL 60601',
        totalBilled: 54320.00,
        currency: r'$',
        invoiceCount: 15,
        lastInvoiceDate: DateTime(2025, 12, 18),
        status: 'active',
        avatar:
            'https://img.rocket.new/generatedImages/rocket_gen_img_1080cd3cc-1763296113306.png',
        semanticLabel:
            'Professional headshot of an Indian woman with long black hair wearing a red blazer',
        addedDate: DateTime(2024, 2, 28),
      ),
    ];
  }
}
