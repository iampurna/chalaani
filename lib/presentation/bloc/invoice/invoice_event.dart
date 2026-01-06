import '../../../domain/entities/invoice_entity.dart';

abstract class InvoiceEvent {
  const InvoiceEvent();
}

class LoadInvoices extends InvoiceEvent {
  final bool isRetry;

  const LoadInvoices({this.isRetry = false});
}

class SearchInvoices extends InvoiceEvent {
  final String query;

  const SearchInvoices(this.query);

  @override
  List<Object?> get props => [query];
}

class FilterInvoices extends InvoiceEvent {
  final DateTime? startDate;
  final DateTime? endDate;
  final List<String>? statuses;
  final double? minAmount;
  final double? maxAmount;

  const FilterInvoices({
    this.startDate,
    this.endDate,
    this.statuses,
    this.minAmount,
    this.maxAmount,
  });

  @override
  List<Object?> get props => [
    startDate,
    endDate,
    statuses,
    minAmount,
    maxAmount,
  ];
}

class CreateInvoice extends InvoiceEvent {
  final InvoiceEntity invoice;

  const CreateInvoice(this.invoice);

  @override
  List<Object?> get props => [invoice];
}

class UpdateInvoice extends InvoiceEvent {
  final InvoiceEntity invoice;

  const UpdateInvoice(this.invoice);

  @override
  List<Object?> get props => [invoice];
}

class DeleteInvoice extends InvoiceEvent {
  final String id;

  const DeleteInvoice(this.id);

  @override
  List<Object?> get props => [id];
}

class LoadStatistics extends InvoiceEvent {}
