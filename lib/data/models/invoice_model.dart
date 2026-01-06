import '../../domain/entities/invoice_entity.dart';

class InvoiceModel extends InvoiceEntity {
  final String id;

  final String invoiceNumber;

  final String clientName;

  final String clientAvatar;

  final String semanticLabel;

  final double amount;

  final String status;

  final DateTime date;

  final DateTime dueDate;

  final String currency;

  final bool taxEnabled;

  final double taxPercentage;

  final String notes;

  final String lineItemsJson;

  InvoiceModel({
    required this.id,
    required this.invoiceNumber,
    required this.clientName,
    required this.clientAvatar,
    required this.semanticLabel,
    required this.amount,
    required this.status,
    required this.date,
    required this.dueDate,
    required this.currency,
    required List<LineItemEntity> lineItems,
    required this.taxEnabled,
    required this.taxPercentage,
    required this.notes,
  }) : lineItemsJson = _encodeLineItems(lineItems),
       super(
         id: id,
         invoiceNumber: invoiceNumber,
         clientName: clientName,
         clientAvatar: clientAvatar,
         semanticLabel: semanticLabel,
         amount: amount,
         status: status,
         date: date,
         dueDate: dueDate,
         currency: currency,
         lineItems: lineItems,
         taxEnabled: taxEnabled,
         taxPercentage: taxPercentage,
         notes: notes,
       );

  static String _encodeLineItems(List<LineItemEntity> items) {
    return items
        .map((item) => '${item.description}|${item.quantity}|${item.rate}')
        .join(';;');
  }

  static List<LineItemEntity> _decodeLineItems(String encoded) {
    if (encoded.isEmpty) return [];
    return encoded.split(';;').map((item) {
      final parts = item.split('|');
      return LineItemEntity(
        description: parts[0],
        quantity: double.parse(parts[1]),
        rate: double.parse(parts[2]),
      );
    }).toList();
  }

  factory InvoiceModel.fromEntity(InvoiceEntity entity) {
    return InvoiceModel(
      id: entity.id,
      invoiceNumber: entity.invoiceNumber,
      clientName: entity.clientName,
      clientAvatar: entity.clientAvatar,
      semanticLabel: entity.semanticLabel,
      amount: entity.amount,
      status: entity.status,
      date: entity.date,
      dueDate: entity.dueDate,
      currency: entity.currency,
      lineItems: entity.lineItems,
      taxEnabled: entity.taxEnabled,
      taxPercentage: entity.taxPercentage,
      notes: entity.notes,
    );
  }

  InvoiceEntity toEntity() {
    return InvoiceEntity(
      id: id,
      invoiceNumber: invoiceNumber,
      clientName: clientName,
      clientAvatar: clientAvatar,
      semanticLabel: semanticLabel,
      amount: amount,
      status: status,
      date: date,
      dueDate: dueDate,
      currency: currency,
      lineItems: _decodeLineItems(lineItemsJson),
      taxEnabled: taxEnabled,
      taxPercentage: taxPercentage,
      notes: notes,
    );
  }
}
