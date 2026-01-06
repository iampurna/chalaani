import 'package:equatable/equatable.dart';

class ClientEntity extends Equatable {
  final String id;
  final String name;
  final String company;
  final String email;
  final String phone;
  final String address;
  final double totalBilled;
  final String currency;
  final int invoiceCount;
  final DateTime lastInvoiceDate;
  final String status;
  final String avatar;
  final String semanticLabel;
  final DateTime addedDate;

  const ClientEntity({
    required this.id,
    required this.name,
    required this.company,
    required this.email,
    required this.phone,
    required this.address,
    required this.totalBilled,
    required this.currency,
    required this.invoiceCount,
    required this.lastInvoiceDate,
    required this.status,
    required this.avatar,
    required this.semanticLabel,
    required this.addedDate,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    company,
    email,
    phone,
    address,
    totalBilled,
    currency,
    invoiceCount,
    lastInvoiceDate,
    status,
    avatar,
    semanticLabel,
    addedDate,
  ];
}
