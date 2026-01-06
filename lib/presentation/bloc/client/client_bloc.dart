import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/client/create_client_usecase.dart';
import '../../../domain/usecases/client/delete_client_usecase.dart';
import '../../../domain/usecases/client/filter_clients_usecase.dart';
import '../../../domain/usecases/client/get_clients_usecase.dart';
import '../../../domain/usecases/client/search_clients_usecase.dart';
import '../../../domain/usecases/client/update_client_usecase.dart';
import './client_event.dart';
import './client_state.dart';
import '../invoice/invoice_bloc.dart';

class ClientBloc extends Bloc<ClientEvent, ClientState> {
  final GetClientsUseCase getClientsUseCase;
  final CreateClientUseCase createClientUseCase;
  final UpdateClientUseCase updateClientUseCase;
  final DeleteClientUseCase deleteClientUseCase;
  final SearchClientsUseCase searchClientsUseCase;
  final FilterClientsUseCase filterClientsUseCase;

  static const int _maxRetries = 3;
  static const Duration _timeout = Duration(seconds: 10);
  static const Duration _retryDelay = Duration(seconds: 2);

  ClientBloc({
    required this.getClientsUseCase,
    required this.createClientUseCase,
    required this.updateClientUseCase,
    required this.deleteClientUseCase,
    required this.searchClientsUseCase,
    required this.filterClientsUseCase,
  }) : super(ClientInitial()) {
    on<LoadClients>(_onLoadClients);
    on<SearchClients>(_onSearchClients);
    on<FilterClients>(_onFilterClients);
    on<CreateClient>(_onCreateClient);
    on<UpdateClient>(_onUpdateClient);
    on<DeleteClient>(_onDeleteClient);
  }

  Future<void> _onLoadClients(
    LoadClients event,
    Emitter<ClientState> emit,
  ) async {
    emit(ClientLoading());

    final result = await _executeWithRetry(
      () => getClientsUseCase(),
      retries: event.isRetry ? 1 : _maxRetries,
    );

    result.fold(
      (error) => emit(
        ClientError(
          error,
          canRetry: true,
          onRetry: () => add(LoadClients(isRetry: true)),
        ),
      ),
      (clients) => emit(ClientLoaded(clients)),
    );
  }

  Future<void> _onSearchClients(
    SearchClients event,
    Emitter<ClientState> emit,
  ) async {
    emit(ClientLoading());

    final result = await _executeWithRetry(
      () => searchClientsUseCase(event.query),
      retries: 2,
    );

    result.fold(
      (error) => emit(
        ClientError(
          error,
          canRetry: true,
          onRetry: () => add(SearchClients(event.query)),
        ),
      ),
      (clients) => emit(ClientLoaded(clients)),
    );
  }

  Future<void> _onFilterClients(
    FilterClients event,
    Emitter<ClientState> emit,
  ) async {
    emit(ClientLoading());

    final result = await _executeWithRetry(
      () => filterClientsUseCase(event.filterType),
      retries: 2,
    );

    result.fold(
      (error) => emit(ClientError(error)),
      (clients) => emit(ClientLoaded(clients)),
    );
  }

  Future<void> _onCreateClient(
    CreateClient event,
    Emitter<ClientState> emit,
  ) async {
    final result = await _executeWithRetry(
      () => createClientUseCase(event.client),
      retries: _maxRetries,
    );

    result.fold(
      (error) => emit(
        ClientError(
          'Failed to create client: $error',
          canRetry: true,
          onRetry: () => add(CreateClient(event.client)),
        ),
      ),
      (_) {
        emit(ClientOperationSuccess('Client created successfully'));
        add(const LoadClients());
      },
    );
  }

  Future<void> _onUpdateClient(
    UpdateClient event,
    Emitter<ClientState> emit,
  ) async {
    final result = await _executeWithRetry(
      () => updateClientUseCase(event.client),
      retries: _maxRetries,
    );

    result.fold(
      (error) => emit(
        ClientError(
          'Failed to update client: $error',
          canRetry: true,
          onRetry: () => add(UpdateClient(event.client)),
        ),
      ),
      (_) {
        emit(ClientOperationSuccess('Client updated successfully'));
        add(const LoadClients());
      },
    );
  }

  Future<void> _onDeleteClient(
    DeleteClient event,
    Emitter<ClientState> emit,
  ) async {
    final result = await _executeWithRetry(
      () => deleteClientUseCase(event.id),
      retries: _maxRetries,
    );

    result.fold(
      (error) => emit(
        ClientError(
          'Failed to delete client: $error',
          canRetry: true,
          onRetry: () => add(DeleteClient(event.id)),
        ),
      ),
      (_) {
        emit(ClientOperationSuccess('Client deleted successfully'));
        add(const LoadClients());
      },
    );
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
      } on TimeoutException {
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
