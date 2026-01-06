import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../domain/entities/invoice_entity.dart';
import '../../../domain/usecases/invoice/create_invoice_usecase.dart';
import '../../../domain/usecases/invoice/delete_invoice_usecase.dart';
import '../../../domain/usecases/invoice/get_invoices_usecase.dart';
import '../../../domain/usecases/invoice/get_statistics_usecase.dart';
import '../../../domain/usecases/invoice/search_invoices_usecase.dart';
import '../../../domain/usecases/invoice/update_invoice_usecase.dart';
import '../../../domain/usecases/invoice/filter_invoices_usecase.dart';
import './invoice_event.dart';
import './invoice_state.dart';

class InvoiceBloc extends Bloc<InvoiceEvent, InvoiceState> {
  final GetInvoicesUseCase getInvoicesUseCase;
  final CreateInvoiceUseCase createInvoiceUseCase;
  final UpdateInvoiceUseCase updateInvoiceUseCase;
  final DeleteInvoiceUseCase deleteInvoiceUseCase;
  final SearchInvoicesUseCase searchInvoicesUseCase;
  final GetStatisticsUseCase getStatisticsUseCase;
  final FilterInvoicesUseCase filterInvoicesUseCase;

  static const int _maxRetries = 3;
  static const Duration _timeout = Duration(seconds: 10);
  static const Duration _retryDelay = Duration(seconds: 2);

  InvoiceBloc({
    required this.getInvoicesUseCase,
    required this.createInvoiceUseCase,
    required this.updateInvoiceUseCase,
    required this.deleteInvoiceUseCase,
    required this.searchInvoicesUseCase,
    required this.getStatisticsUseCase,
    required this.filterInvoicesUseCase,
  }) : super(InvoiceInitial()) {
    on<LoadInvoices>(_onLoadInvoices);
    on<SearchInvoices>(_onSearchInvoices);
    on<FilterInvoices>(_onFilterInvoices);
    on<CreateInvoice>(_onCreateInvoice);
    on<UpdateInvoice>(_onUpdateInvoice);
    on<DeleteInvoice>(_onDeleteInvoice);
    on<LoadStatistics>(_onLoadStatistics);
  }

  Future<void> _onLoadInvoices(
    LoadInvoices event,
    Emitter<InvoiceState> emit,
  ) async {
    emit(InvoiceLoading());

    final result = await _executeWithRetry(() async {
      final invoices = await getInvoicesUseCase();
      final statistics = await getStatisticsUseCase();
      return {'invoices': invoices, 'statistics': statistics};
    }, retries: event.isRetry ? 1 : _maxRetries);

    result.fold(
      (error) => emit(
        InvoiceError(
          error,
          canRetry: true,
          onRetry: () => add(LoadInvoices(isRetry: true)),
        ),
      ),
      (data) => emit(
        InvoiceLoaded(
          List<InvoiceEntity>.from(data['invoices'] as List),
          statistics: data['statistics'] as Map<String, dynamic>?,
        ),
      ),
    );
  }

  Future<void> _onSearchInvoices(
    SearchInvoices event,
    Emitter<InvoiceState> emit,
  ) async {
    emit(InvoiceLoading());

    final result = await _executeWithRetry(
      () => searchInvoicesUseCase(event.query),
      retries: 2,
    );

    result.fold(
      (error) => emit(
        InvoiceError(
          error,
          canRetry: true,
          onRetry: () => add(SearchInvoices(event.query)),
        ),
      ),
      (invoices) => emit(InvoiceLoaded(invoices)),
    );
  }

  Future<void> _onFilterInvoices(
    FilterInvoices event,
    Emitter<InvoiceState> emit,
  ) async {
    emit(InvoiceLoading());

    final result = await _executeWithRetry(
      () => filterInvoicesUseCase(
        startDate: event.startDate,
        endDate: event.endDate,
        statuses: event.statuses,
        minAmount: event.minAmount,
        maxAmount: event.maxAmount,
      ),
      retries: 2,
    );

    result.fold(
      (error) => emit(
        InvoiceError(
          error,
          canRetry: true,
          onRetry: () => add(
            FilterInvoices(
              startDate: event.startDate,
              endDate: event.endDate,
              statuses: event.statuses,
              minAmount: event.minAmount,
              maxAmount: event.maxAmount,
            ),
          ),
        ),
      ),
      (invoices) => emit(InvoiceLoaded(invoices)),
    );
  }

  Future<void> _onCreateInvoice(
    CreateInvoice event,
    Emitter<InvoiceState> emit,
  ) async {
    final result = await _executeWithRetry(
      () => createInvoiceUseCase(event.invoice),
      retries: _maxRetries,
    );

    result.fold(
      (error) => emit(
        InvoiceError(
          'Failed to create invoice: $error',
          canRetry: true,
          onRetry: () => add(CreateInvoice(event.invoice)),
        ),
      ),
      (_) {
        emit(InvoiceOperationSuccess('Invoice created successfully'));
        add(LoadInvoices());
      },
    );
  }

  Future<void> _onUpdateInvoice(
    UpdateInvoice event,
    Emitter<InvoiceState> emit,
  ) async {
    final result = await _executeWithRetry(
      () => updateInvoiceUseCase(event.invoice),
      retries: _maxRetries,
    );

    result.fold(
      (error) => emit(
        InvoiceError(
          'Failed to update invoice: $error',
          canRetry: true,
          onRetry: () => add(UpdateInvoice(event.invoice)),
        ),
      ),
      (_) {
        emit(InvoiceOperationSuccess('Invoice updated successfully'));
        add(LoadInvoices());
      },
    );
  }

  Future<void> _onDeleteInvoice(
    DeleteInvoice event,
    Emitter<InvoiceState> emit,
  ) async {
    final result = await _executeWithRetry(
      () => deleteInvoiceUseCase(event.id),
      retries: _maxRetries,
    );

    result.fold(
      (error) => emit(
        InvoiceError(
          'Failed to delete invoice: $error',
          canRetry: true,
          onRetry: () => add(DeleteInvoice(event.id)),
        ),
      ),
      (_) {
        emit(InvoiceOperationSuccess('Invoice deleted successfully'));
        add(LoadInvoices());
      },
    );
  }

  Future<void> _onLoadStatistics(
    LoadStatistics event,
    Emitter<InvoiceState> emit,
  ) async {
    final result = await _executeWithRetry(
      () => getStatisticsUseCase(),
      retries: 2,
    );

    result.fold((error) => emit(InvoiceError(error)), (statistics) {
      if (state is InvoiceLoaded) {
        final currentState = state as InvoiceLoaded;
        emit(InvoiceLoaded(currentState.invoices, statistics: statistics));
      }
    });
  }

  Future<Either<String, T>> _executeWithRetry<T>(
    Future<T> Function() operation, {
    required int retries,
  }) async {
    int attempts = 0;

    while (attempts <= retries) {
      try {
        final result = await operation().timeout(_timeout);
        return Right(result);
      } on TimeoutException catch (_) {
        if (attempts == retries) {
          return const Left(
            'Operation timed out. Please check your connection and try again.',
          );
        }
      } catch (e) {
        if (attempts == retries) {
          return Left(_formatError(e));
        }
      }

      attempts++;
      if (attempts <= retries) {
        await Future.delayed(_retryDelay * attempts);
      }
    }

    return const Left('Operation failed after multiple attempts');
  }

  String _formatError(dynamic error) {
    if (error.toString().contains('Failed to')) {
      return error.toString();
    }
    return 'An unexpected error occurred. Please try again.';
  }
}

class Either<L, R> {
  final L? _left;
  final R? _right;

  const Either._(this._left, this._right);

  factory Either.left(L value) => Either._(value, null);
  factory Either.right(R value) => Either._(null, value);

  void fold(void Function(L) onLeft, void Function(R) onRight) {
    if (_left != null) {
      onLeft(_left as L);
    } else {
      onRight(_right as R);
    }
  }
}

class Left<L, R> extends Either<L, R> {
  const Left(L value) : super._(value, null);
}

class Right<L, R> extends Either<L, R> {
  const Right(R value) : super._(null, value);
}
