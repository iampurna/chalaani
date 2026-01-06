import '../../../domain/entities/invoice_entity.dart';

abstract class InvoiceState {
  const InvoiceState();
}

class InvoiceInitial extends InvoiceState {}

class InvoiceLoading extends InvoiceState {}

class InvoiceLoaded extends InvoiceState {
  final List<InvoiceEntity> invoices;
  final Map<String, dynamic>? statistics;

  const InvoiceLoaded(this.invoices, {this.statistics});
}

class InvoiceOperationSuccess extends InvoiceState {
  final String message;

  const InvoiceOperationSuccess(this.message);
}

class InvoiceError extends InvoiceState {
  final String message;
  final bool canRetry;
  final void Function()? onRetry;

  const InvoiceError(this.message, {this.canRetry = false, this.onRetry});
}
