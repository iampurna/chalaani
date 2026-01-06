import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../core/dependency_injection.dart';
import '../../domain/entities/client_entity.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../bloc/client/client_bloc.dart';
import '../bloc/client/client_event.dart';
import '../bloc/client/client_state.dart';
import './widgets/client_list_item_widget.dart';
import './widgets/empty_state_widget.dart';

class ClientManagement extends StatelessWidget {
  const ClientManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ClientBloc>()..add(LoadClients()),
      child: const _ClientManagementView(),
    );
  }
}

class _ClientManagementView extends StatefulWidget {
  const _ClientManagementView();

  @override
  State<_ClientManagementView> createState() => _ClientManagementViewState();
}

class _ClientManagementViewState extends State<_ClientManagementView> {
  final TextEditingController _searchController = TextEditingController();
  String _filterType = 'all';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: CustomAppBar(
        title: 'Clients',
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterOptions,
          ),
        ],
      ),
      body: BlocConsumer<ClientBloc, ClientState>(
        listener: (context, state) {
          if (state is ClientOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                behavior: SnackBarBehavior.floating,
              ),
            );
          } else if (state is ClientError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: theme.colorScheme.error,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is ClientLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ClientLoaded) {
            final clients = state.clients;

            if (clients.isEmpty) {
              return EmptyStateWidget(onAddClient: _handleAddClient);
            }

            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(4.w),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search clients...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (query) {
                      context.read<ClientBloc>().add(SearchClients(query));
                    },
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    itemCount: clients.length,
                    itemBuilder: (context, index) {
                      final client = clients[index];
                      return ClientListItemWidget(
                        client: client,
                        onTap: () => _handleClientTap(client),
                        onDelete: () => _handleDeleteClient(client),
                      );
                    },
                  ),
                ),
              ],
            );
          }

          return const Center(child: Text('Something went wrong'));
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _handleAddClient,
        icon: const Icon(Icons.add),
        label: const Text('Add Client'),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentRoute: '/client-management',
        onNavigate: (route) => Navigator.pushNamed(context, route),
      ),
    );
  }

  void _showFilterOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: const Text('All Clients'),
            onTap: () {
              setState(() => _filterType = 'all');
              context.read<ClientBloc>().add(const FilterClients('all'));
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: const Text('Recent'),
            onTap: () {
              setState(() => _filterType = 'recent');
              context.read<ClientBloc>().add(const FilterClients('recent'));
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: const Text('High Value'),
            onTap: () {
              setState(() => _filterType = 'high-value');
              context.read<ClientBloc>().add(const FilterClients('high-value'));
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  void _handleClientTap(ClientEntity client) {
    HapticFeedback.lightImpact();
  }

  void _handleDeleteClient(ClientEntity client) {
    HapticFeedback.heavyImpact();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Client'),
        content: Text('Are you sure you want to delete ${client.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<ClientBloc>().add(DeleteClient(client.id));
              Navigator.pop(dialogContext);
            },
            child: Text(
              'Delete',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }

  void _handleAddClient() {
    HapticFeedback.mediumImpact();
  }
}
