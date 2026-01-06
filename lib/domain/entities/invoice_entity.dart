import 'package:equatable/equatable.dart';

class InvoiceEntity extends Equatable {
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
  final List<LineItemEntity> lineItems;
  final bool taxEnabled;
  final double taxPercentage;
  final String notes;

  const InvoiceEntity({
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
    required this.lineItems,
    required this.taxEnabled,
    required this.taxPercentage,
    required this.notes,
  });

  @override
  List<Object?> get props => [
    id,
    invoiceNumber,
    clientName,
    clientAvatar,
    semanticLabel,
    amount,
    status,
    date,
    dueDate,
    currency,
    lineItems,
    taxEnabled,
    taxPercentage,
    notes,
  ];
}

class LineItemEntity extends Equatable {
  final String description;
  final double quantity;
  final double rate;

  const LineItemEntity({
    required this.description,
    required this.quantity,
    required this.rate,
  });

  double get total => quantity * rate;

  @override
  List<Object?> get props => [description, quantity, rate];
}
