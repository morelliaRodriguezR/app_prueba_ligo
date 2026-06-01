import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/movement.dart';
import '../../domain/usecases/logout_user.dart';
import '../../../../core/usecases/usecase.dart';
import '../bloc/movements_bloc.dart';
import '../bloc/movements_event.dart';
import '../bloc/movements_state.dart';
import 'login_page.dart';
import 'package:app_prueba_ligo/injection_container.dart' as di;

class MovementsPage extends StatefulWidget {
  const MovementsPage({super.key});

  @override
  State<MovementsPage> createState() => _MovementsPageState();
}

class _MovementsPageState extends State<MovementsPage> {
  late MovementsBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = di.sl<MovementsBloc>();
    bloc.add(LoadMovements());
  }

  void _logout() async {
    await di.sl<LogoutUser>().call(NoParams());
    if (mounted) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movimientos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Cerrar sesión',
          ),
        ],
      ),
      body: BlocProvider.value(
        value: bloc,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tus Movimientos',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: colorScheme.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Consulta, filtra y actualiza tu historial de transacciones.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onPrimary.withOpacity(0.88),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search),
                      hintText: 'Buscar por descripción',
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => bloc.add(SearchMovements('')),
                      ),
                    ),
                    onChanged: (v) => bloc.add(SearchMovements(v)),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: MovementFilter.values.map((filter) {
                      final label = switch (filter) {
                        MovementFilter.all => 'Todos',
                        MovementFilter.income => 'Ingresos',
                        MovementFilter.outcome => 'Salidas',
                      };
                      final icon = switch (filter) {
                        MovementFilter.all => Icons.list_alt,
                        MovementFilter.income => Icons.arrow_downward,
                        MovementFilter.outcome => Icons.arrow_upward,
                      };
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: BlocBuilder<MovementsBloc, MovementsState>(
                            builder: (context, state) {
                              final active =
                                  state is MovementsLoaded &&
                                  state.filter == filter;
                              return FilterChip(
                                avatar: Icon(
                                  icon,
                                  size: 18,
                                  color: active
                                      ? colorScheme.onPrimary
                                      : colorScheme.primary,
                                ),
                                label: Text(label),
                                selected: active,
                                selectedColor: colorScheme.primary,
                                showCheckmark: false,
                                labelStyle: TextStyle(
                                  color: active
                                      ? colorScheme.onPrimary
                                      : colorScheme.onSurface,
                                ),
                                onSelected: (_) =>
                                    bloc.add(FilterMovements(filter)),
                              );
                            },
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<MovementsBloc, MovementsState>(
                builder: (context, state) {
                  if (state is MovementsLoading) {
                    return ListView.separated(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return Container(
                          height: 86,
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceVariant,
                            borderRadius: BorderRadius.circular(16),
                          ),
                        );
                      },
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                    );
                  } else if (state is MovementsLoaded) {
                    if (state.movements.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.inbox,
                              size: 64,
                              color: colorScheme.onBackground.withOpacity(0.4),
                            ),
                            const SizedBox(height: 14),
                            const Text('No hay movimientos'),
                            const SizedBox(height: 6),
                            Text(
                              'Aún no se han registrado transacciones.',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      );
                    }
                    return RefreshIndicator(
                      color: colorScheme.primary,
                      onRefresh: () async {
                        bloc.add(RefreshMovements());
                      },
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        itemCount: state.movements.length,
                        itemBuilder: (context, index) {
                          final Movement m = state.movements[index];
                          return Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                            margin: const EdgeInsets.only(bottom: 12),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 14,
                              ),
                              leading: CircleAvatar(
                                radius: 24,
                                backgroundColor: m.isIncome
                                    ? Colors.green.shade50
                                    : Colors.red.shade50,
                                child: Icon(
                                  m.isIncome
                                      ? Icons.arrow_downward
                                      : Icons.arrow_upward,
                                  color: m.isIncome ? Colors.green : Colors.red,
                                ),
                              ),
                              title: Text(
                                m.description,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                m.date.toLocal().toString(),
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              trailing: Text(
                                '${m.amount.toStringAsFixed(2)}',
                                style: TextStyle(
                                  color: m.isIncome ? Colors.green : Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              onTap: () => _showDetail(context, m),
                            ),
                          );
                        },
                      ),
                    );
                  } else if (state is MovementsError) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: colorScheme.error,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            state.message,
                            style: TextStyle(color: colorScheme.error),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () => bloc.add(LoadMovements()),
                            child: const Text('Reintentar'),
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetail(BuildContext context, Movement m) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(m.description),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Fecha: ${m.date.toLocal()}'),
            Text('Monto: ${m.amount.toStringAsFixed(2)}'),
            Text('Tipo: ${m.isIncome ? 'Ingreso' : 'Salida'}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}
