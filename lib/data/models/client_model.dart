import '../../domain/entities/client_entity.dart';

class ClientModel extends ClientEntity {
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

  final DateTime createdAt;

  ClientModel({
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
    required this.createdAt,
  }) : super(
         id: id,
         name: name,
         company: company,
         email: email,
         phone: phone,
         address: address,
         totalBilled: totalBilled,
         currency: currency,
         invoiceCount: invoiceCount,
         lastInvoiceDate: lastInvoiceDate,
         status: status,
         avatar: avatar,
         semanticLabel: semanticLabel,
         addedDate: createdAt,
       );

  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['id'] as String,
      name: json['name'] as String,
      company: json['company'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      address: json['address'] as String,
      totalBilled: (json['totalBilled'] as num).toDouble(),
      currency: json['currency'] as String,
      invoiceCount: json['invoiceCount'] as int,
      lastInvoiceDate: DateTime.parse(json['lastInvoiceDate'] as String),
      status: json['status'] as String,
      avatar: json['avatar'] as String,
      semanticLabel: json['semanticLabel'] as String,
      createdAt: DateTime.parse(json['addedDate'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'company': company,
      'email': email,
      'phone': phone,
      'address': address,
      'totalBilled': totalBilled,
      'currency': currency,
      'invoiceCount': invoiceCount,
      'lastInvoiceDate': lastInvoiceDate.toIso8601String(),
      'status': status,
      'avatar': avatar,
      'semanticLabel': semanticLabel,
      'addedDate': createdAt.toIso8601String(),
    };
  }

  factory ClientModel.fromEntity(ClientEntity entity) {
    return ClientModel(
      id: entity.id,
      name: entity.name,
      company: entity.company,
      email: entity.email,
      phone: entity.phone,
      address: entity.address,
      totalBilled: entity.totalBilled,
      currency: entity.currency,
      invoiceCount: entity.invoiceCount,
      lastInvoiceDate: entity.lastInvoiceDate,
      status: entity.status,
      avatar: entity.avatar,
      semanticLabel: entity.semanticLabel,
      createdAt: entity.addedDate,
    );
  }

  ClientEntity toEntity() => this;
}
