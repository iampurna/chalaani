import '../../../domain/entities/client_entity.dart';

abstract class ClientState {
  const ClientState();
}

class ClientInitial extends ClientState {}

class ClientLoading extends ClientState {}

class ClientLoaded extends ClientState {
  final List<ClientEntity> clients;

  const ClientLoaded(this.clients);
}

class ClientOperationSuccess extends ClientState {
  final String message;

  const ClientOperationSuccess(this.message);
}

class ClientError extends ClientState {
  final String message;
  final bool canRetry;
  final void Function()? onRetry;

  const ClientError(this.message, {this.canRetry = false, this.onRetry});
}
