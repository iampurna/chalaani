import 'package:equatable/equatable.dart';

import '../../../domain/entities/client_entity.dart';

abstract class ClientEvent extends Equatable {
  const ClientEvent();

  @override
  List<Object?> get props => [];
}

class LoadClients extends ClientEvent {
  final bool isRetry;

  const LoadClients({this.isRetry = false});
}

class SearchClients extends ClientEvent {
  final String query;

  const SearchClients(this.query);

  @override
  List<Object?> get props => [query];
}

class FilterClients extends ClientEvent {
  final String filterType;

  const FilterClients(this.filterType);

  @override
  List<Object?> get props => [filterType];
}

class CreateClient extends ClientEvent {
  final ClientEntity client;

  const CreateClient(this.client);

  @override
  List<Object?> get props => [client];
}

class UpdateClient extends ClientEvent {
  final ClientEntity client;

  const UpdateClient(this.client);

  @override
  List<Object?> get props => [client];
}

class DeleteClient extends ClientEvent {
  final String id;

  const DeleteClient(this.id);

  @override
  List<Object?> get props => [id];
}
