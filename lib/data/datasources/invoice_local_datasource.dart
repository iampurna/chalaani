import '../../domain/entities/invoice_entity.dart';
import '../../core/json_storage.dart';

class InvoiceLocalDataSource {
  final JsonStorage jsonStorage;

  InvoiceLocalDataSource(this.jsonStorage);

  Future<List<InvoiceEntity>> getInvoices() async {
    try {
      final data = await jsonStorage.getList('invoices');
      if (data != null && data.isNotEmpty) {
        return data
            .map((json) => _InvoiceModelJson.fromJson(json).toEntity())
            .toList();
      }
      return _getMockInvoices();
    } catch (e) {
      throw Exception('Failed to load invoices: $e');
    }
  }

  Future<void> saveInvoices(List<InvoiceEntity> invoices) async {
    try {
      final data = invoices
          .map((invoice) => _InvoiceModelJson.fromEntity(invoice).toJson())
          .toList();
      await jsonStorage.saveList('invoices', data);
    } catch (e) {
      throw Exception('Failed to save invoices: $e');
    }
  }

  Future<InvoiceEntity> getInvoiceById(String id) async {
    try {
      final invoices = await getInvoices();
      return invoices.firstWhere((invoice) => invoice.id == id);
    } catch (e) {
      throw Exception('Failed to get invoice: $e');
    }
  }

  Future<void> createInvoice(InvoiceEntity invoice) async {
    try {
      final invoices = await getInvoices();
      invoices.add(invoice);
      await saveInvoices(invoices);
    } catch (e) {
      throw Exception('Failed to create invoice: $e');
    }
  }

  Future<void> updateInvoice(InvoiceEntity invoice) async {
    try {
      final invoices = await getInvoices();
      final index = invoices.indexWhere((inv) => inv.id == invoice.id);
      if (index != -1) {
        invoices[index] = invoice;
        await saveInvoices(invoices);
      } else {
        throw Exception('Invoice not found');
      }
    } catch (e) {
      throw Exception('Failed to update invoice: $e');
    }
  }

  Future<void> deleteInvoice(String id) async {
    try {
      final invoices = await getInvoices();
      invoices.removeWhere((invoice) => invoice.id == id);
      await saveInvoices(invoices);
    } catch (e) {
      throw Exception('Failed to delete invoice: $e');
    }
  }

  List<InvoiceEntity> _getMockInvoices() {
    return [
      InvoiceEntity(
        id: 'INV-001',
        invoiceNumber: 'INV-001',
        clientName: 'Sarah Johnson',
        clientAvatar:
            'https://img.rocket.new/generatedImages/rocket_gen_img_14da91c34-1763294780479.png',
        semanticLabel:
            'Professional headshot of a woman with shoulder-length brown hair wearing a navy blazer',
        amount: 2450.00,
        status: 'paid',
        date: DateTime(2025, 12, 20),
        dueDate: DateTime(2025, 12, 27),
        currency: 'USD',
        lineItems: const [
          LineItemEntity(
            description: 'Web Development',
            quantity: 40,
            rate: 50.0,
          ),
          LineItemEntity(
            description: 'Design Services',
            quantity: 10,
            rate: 45.0,
          ),
        ],
        taxEnabled: true,
        taxPercentage: 10.0,
        notes: 'Thank you for your business!',
      ),
      InvoiceEntity(
        id: 'INV-002',
        invoiceNumber: 'INV-002',
        clientName: 'Michael Chen',
        clientAvatar:
            'https://img.rocket.new/generatedImages/rocket_gen_img_1455e6369-1763293515764.png',
        semanticLabel:
            'Professional headshot of an Asian man with short black hair wearing a gray suit',
        amount: 1850.00,
        status: 'sent',
        date: DateTime(2025, 12, 18),
        dueDate: DateTime(2025, 12, 25),
        currency: 'USD',
        lineItems: const [
          LineItemEntity(
            description: 'Consulting Services',
            quantity: 20,
            rate: 75.0,
          ),
          LineItemEntity(
            description: 'Project Management',
            quantity: 10,
            rate: 60.0,
          ),
        ],
        taxEnabled: true,
        taxPercentage: 8.0,
        notes: 'Payment due within 7 days',
      ),
      InvoiceEntity(
        id: 'INV-003',
        invoiceNumber: 'INV-003',
        clientName: 'Emily Rodriguez',
        clientAvatar:
            'https://img.rocket.new/generatedImages/rocket_gen_img_162a57531-1763296100992.png',
        semanticLabel:
            'Professional headshot of a Hispanic woman with long dark hair wearing a white blouse',
        amount: 3200.00,
        status: 'overdue',
        date: DateTime(2025, 12, 10),
        dueDate: DateTime(2025, 12, 17),
        currency: 'USD',
        lineItems: const [
          LineItemEntity(
            description: 'Marketing Campaign',
            quantity: 1,
            rate: 2500.0,
          ),
          LineItemEntity(
            description: 'Content Creation',
            quantity: 14,
            rate: 50.0,
          ),
        ],
        taxEnabled: false,
        taxPercentage: 0.0,
        notes: 'Urgent: Payment overdue',
      ),
      InvoiceEntity(
        id: 'INV-004',
        invoiceNumber: 'INV-004',
        clientName: 'David Thompson',
        clientAvatar:
            'https://img.rocket.new/generatedImages/rocket_gen_img_12152daa9-1763295597331.png',
        semanticLabel:
            'Professional headshot of a man with short blonde hair wearing a blue shirt',
        amount: 950.00,
        status: 'draft',
        date: DateTime(2025, 12, 22),
        dueDate: DateTime(2025, 12, 29),
        currency: 'USD',
        lineItems: const [
          LineItemEntity(description: 'Logo Design', quantity: 1, rate: 800.0),
          LineItemEntity(
            description: 'Brand Guidelines',
            quantity: 1,
            rate: 150.0,
          ),
        ],
        taxEnabled: true,
        taxPercentage: 5.0,
        notes: 'Draft - pending client approval',
      ),
      InvoiceEntity(
        id: 'INV-005',
        invoiceNumber: 'INV-005',
        clientName: 'Lisa Anderson',
        clientAvatar:
            'https://img.rocket.new/generatedImages/rocket_gen_img_120f9d597-1763293939407.png',
        semanticLabel:
            'Professional headshot of a woman with red hair wearing glasses and a green sweater',
        amount: 4100.00,
        status: 'sent',
        date: DateTime(2025, 12, 19),
        dueDate: DateTime(2025, 12, 26),
        currency: 'USD',
        lineItems: const [
          LineItemEntity(
            description: 'Software Development',
            quantity: 50,
            rate: 70.0,
          ),
          LineItemEntity(description: 'Testing & QA', quantity: 15, rate: 40.0),
        ],
        taxEnabled: true,
        taxPercentage: 12.0,
        notes: 'Net 7 payment terms',
      ),
    ];
  }
}

class InvoiceModel {
  final InvoiceEntity entity;

  InvoiceModel(this.entity);

  factory InvoiceModel.fromEntity(InvoiceEntity entity) {
    return InvoiceModel(entity);
  }

  InvoiceEntity toEntity() => entity;

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    return InvoiceModel(
      InvoiceEntity(
        id: json['id'] as String,
        invoiceNumber: json['invoiceNumber'] as String,
        clientName: json['clientName'] as String,
        clientAvatar: json['clientAvatar'] as String,
        semanticLabel: json['semanticLabel'] as String,
        amount: (json['amount'] as num).toDouble(),
        status: json['status'] as String,
        date: DateTime.parse(json['date'] as String),
        dueDate: DateTime.parse(json['dueDate'] as String),
        currency: json['currency'] as String,
        lineItems: (json['lineItems'] as List)
            .map(
              (item) => LineItemEntity(
                description: item['description'] as String,
                quantity: (item['quantity'] as num).toDouble(),
                rate: (item['rate'] as num).toDouble(),
              ),
            )
            .toList(),
        taxEnabled: json['taxEnabled'] as bool,
        taxPercentage: (json['taxPercentage'] as num).toDouble(),
        notes: json['notes'] as String,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': entity.id,
      'invoiceNumber': entity.invoiceNumber,
      'clientName': entity.clientName,
      'clientAvatar': entity.clientAvatar,
      'semanticLabel': entity.semanticLabel,
      'amount': entity.amount,
      'status': entity.status,
      'date': entity.date.toIso8601String(),
      'dueDate': entity.dueDate.toIso8601String(),
      'currency': entity.currency,
      'lineItems': entity.lineItems
          .map(
            (item) => {
              'description': item.description,
              'quantity': item.quantity,
              'rate': item.rate,
            },
          )
          .toList(),
      'taxEnabled': entity.taxEnabled,
      'taxPercentage': entity.taxPercentage,
      'notes': entity.notes,
    };
  }
}

class _InvoiceModelJson {
  final InvoiceEntity entity;

  _InvoiceModelJson(this.entity);

  factory _InvoiceModelJson.fromEntity(InvoiceEntity entity) {
    return _InvoiceModelJson(entity);
  }

  InvoiceEntity toEntity() => entity;

  factory _InvoiceModelJson.fromJson(Map<String, dynamic> json) {
    return _InvoiceModelJson(
      InvoiceEntity(
        id: json['id'] as String,
        invoiceNumber: json['invoiceNumber'] as String,
        clientName: json['clientName'] as String,
        clientAvatar: json['clientAvatar'] as String,
        semanticLabel: json['semanticLabel'] as String,
        amount: (json['amount'] as num).toDouble(),
        status: json['status'] as String,
        date: DateTime.parse(json['date'] as String),
        dueDate: DateTime.parse(json['dueDate'] as String),
        currency: json['currency'] as String,
        lineItems: (json['lineItems'] as List)
            .map(
              (item) => LineItemEntity(
                description: item['description'] as String,
                quantity: (item['quantity'] as num).toDouble(),
                rate: (item['rate'] as num).toDouble(),
              ),
            )
            .toList(),
        taxEnabled: json['taxEnabled'] as bool,
        taxPercentage: (json['taxPercentage'] as num).toDouble(),
        notes: json['notes'] as String,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': entity.id,
      'invoiceNumber': entity.invoiceNumber,
      'clientName': entity.clientName,
      'clientAvatar': entity.clientAvatar,
      'semanticLabel': entity.semanticLabel,
      'amount': entity.amount,
      'status': entity.status,
      'date': entity.date.toIso8601String(),
      'dueDate': entity.dueDate.toIso8601String(),
      'currency': entity.currency,
      'lineItems': entity.lineItems
          .map(
            (item) => {
              'description': item.description,
              'quantity': item.quantity,
              'rate': item.rate,
            },
          )
          .toList(),
      'taxEnabled': entity.taxEnabled,
      'taxPercentage': entity.taxPercentage,
      'notes': entity.notes,
    };
  }
}
