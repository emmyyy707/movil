import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movilsurtitela/domain/entities/user.dart';
import 'package:movilsurtitela/domain/entities/pedido.dart';
import 'package:movilsurtitela/providers/data_provider.dart';
import 'package:movilsurtitela/utils/app_colors.dart';
import 'package:movilsurtitela/utils/formatters.dart';
import 'package:movilsurtitela/presentation/blocs/orders/orders_bloc.dart';
import 'package:movilsurtitela/presentation/blocs/catalog/catalog_bloc.dart';
import 'package:movilsurtitela/presentation/blocs/customers/customers_bloc.dart';
import 'package:movilsurtitela/presentation/pages/admin/clientes_screen.dart';
import 'package:movilsurtitela/presentation/pages/admin/productos_screen.dart';
import 'package:movilsurtitela/presentation/pages/admin/pedidos_screen.dart';
import 'package:movilsurtitela/presentation/pages/admin/abonos_screen.dart';
import 'package:movilsurtitela/presentation/pages/admin/inventario_screen.dart';
import 'package:movilsurtitela/presentation/pages/admin/produccion_screen.dart';
import 'package:movilsurtitela/presentation/pages/admin/domicilios_screen.dart';
import 'package:movilsurtitela/presentation/pages/admin/devoluciones_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  final User user;
  final VoidCallback onLogout;
  final VoidCallback onThemeToggle;
  final bool isDarkMode;

  const AdminDashboardScreen({
    super.key,
    required this.user,
    required this.onLogout,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OrdersBloc>().add(const OrdersLoadRequested());
      context.read<CatalogBloc>().add(const CatalogLoadRequested());
      context.read<CustomersBloc>().add(const CustomersLoadRequested());
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;
    final colors = isDark ? AppColors.dark : AppColors.light;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              color: colors.primary,
              child: Text(
                'Modo solo lectura',
                style: TextStyle(
                  color: isDark ? Colors.black : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildHeader(colors, isDark),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildKPISection(colors, isDark),
                      const SizedBox(height: 24),
                      _buildQuickActions(colors, isDark),
                      const SizedBox(height: 24),
                      _buildAlertsSection(colors),
                      const SizedBox(height: 24),
                      _buildRecentActivitySection(colors),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(colors, isDark),
    );
  }

  Widget _buildHeader(dynamic colors, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(bottom: BorderSide(color: colors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Panel Administrativo',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: colors.text,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Bienvenido, ${widget.user.name}',
                  style: TextStyle(
                    fontSize: 14,
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: widget.onThemeToggle,
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            color: colors.text,
          ),
          IconButton(
            onPressed: widget.onLogout,
            icon: const Icon(Icons.logout),
            color: colors.error,
          ),
        ],
      ),
    );
  }

  Widget _buildKPISection(dynamic colors, bool isDark) {
    return BlocBuilder<OrdersBloc, OrdersState>(
      builder: (context, state) {
        int pedidosPendientes = 0;
        if (state is OrdersLoaded) {
          pedidosPendientes = state.pedidos.where((p) => p.estado != EstadoPedido.entregado && p.estado != EstadoPedido.cancelado).length;
        }
        return Row(
          children: [
            Expanded(child: _buildKPICard('Pedidos', '$pedidosPendientes', Icons.shopping_bag, colors)),
            const SizedBox(width: 12),
            Expanded(child: _buildKPICard('Clientes', '--', Icons.people, colors)),
            const SizedBox(width: 12),
            Expanded(child: _buildKPICard('Productos', '--', Icons.inventory_2, colors)),
          ],
        );
      },
    );
  }

  Widget _buildKPICard(String title, String value, IconData icon, dynamic colors) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: colors.primary, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: colors.text,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(dynamic colors, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Acciones rápidas',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: colors.text,
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.2,
          children: [
            _buildActionCard(Icons.people, 'Clientes', colors, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ClientesScreen()));
            }),
            _buildActionCard(Icons.inventory_2, 'Productos', colors, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ProductosScreen()));
            }),
            _buildActionCard(Icons.shopping_bag, 'Pedidos', colors, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const PedidosScreen()));
            }),
            _buildActionCard(Icons.payments, 'Abonos', colors, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AbonosScreen()));
            }),
            _buildActionCard(Icons.store, 'Inventario', colors, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const InventarioScreen()));
            }),
            _buildActionCard(Icons.precision_manufacturing, 'Producción', colors, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ProduccionScreen()));
            }),
            _buildActionCard(Icons.local_shipping, 'Domicilios', colors, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const DomiciliosScreen()));
            }),
            _buildActionCard(Icons.assignment_return, 'Devoluciones', colors, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const DevolucionesScreen()));
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(IconData icon, String label, dynamic colors, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: colors.primary, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: colors.text,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertsSection(dynamic colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Alertas',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: colors.text,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: colors.border),
          ),
          child: Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Sincronizando datos con el backend...',
                  style: TextStyle(color: colors.text, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecentActivitySection(dynamic colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Actividad reciente',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: colors.text,
          ),
        ),
        const SizedBox(height: 12),
        BlocBuilder<OrdersBloc, OrdersState>(
          builder: (context, state) {
            if (state is OrdersLoaded && state.pedidos.isNotEmpty) {
              final recientes = state.pedidos.take(3).toList();
              return Column(
                children: recientes.map((pedido) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: colors.border),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.receipt_long, color: colors.primary, size: 20),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                pedido.clienteNombre,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: colors.text,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                Formatters.formatCurrency(pedido.total),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: colors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: colors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            _estadoLabel(pedido.estado),
                            style: TextStyle(
                              fontSize: 11,
                              color: colors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            }
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: colors.border),
              ),
              child: Center(
                child: Text(
                  'No hay actividad reciente',
                  style: TextStyle(color: colors.textSecondary),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  String _estadoLabel(EstadoPedido estado) {
    switch (estado) {
      case EstadoPedido.recibido:
        return 'Recibido';
      case EstadoPedido.enProduccion:
        return 'En producción';
      case EstadoPedido.listo:
        return 'Listo';
      case EstadoPedido.despachado:
        return 'Despachado';
      case EstadoPedido.enCamino:
        return 'En camino';
      case EstadoPedido.entregado:
        return 'Entregado';
      case EstadoPedido.cancelado:
        return 'Cancelado';
    }
  }

  Widget _buildBottomNav(dynamic colors, bool isDark) {
    return BottomNavigationBar(
      backgroundColor: colors.surface,
      selectedItemColor: colors.primary,
      unselectedItemColor: colors.textSecondary,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Inicio'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Pedidos'),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Clientes'),
        BottomNavigationBarItem(icon: Icon(Icons.more_vert), label: 'Más'),
      ],
      onTap: (index) {
        setState(() => _selectedIndex = index);
        if (index == 1) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const PedidosScreen()));
        } else if (index == 2) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ClientesScreen()));
        } else if (index == 3) {
          _showMoreOptions(colors, isDark);
        }
      },
    );
  }

  void _showMoreOptions(dynamic colors, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildOptionTile(Icons.inventory_2, 'Productos', colors, () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ProductosScreen()));
            }),
            _buildOptionTile(Icons.payments, 'Abonos', colors, () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AbonosScreen()));
            }),
            _buildOptionTile(Icons.store, 'Inventario', colors, () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const InventarioScreen()));
            }),
            _buildOptionTile(Icons.precision_manufacturing, 'Producción', colors, () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ProduccionScreen()));
            }),
            _buildOptionTile(Icons.local_shipping, 'Domicilios', colors, () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const DomiciliosScreen()));
            }),
            _buildOptionTile(Icons.assignment_return, 'Devoluciones', colors, () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const DevolucionesScreen()));
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile(IconData icon, String label, dynamic colors, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: colors.primary),
      title: Text(label, style: TextStyle(color: colors.text)),
      onTap: onTap,
    );
  }
}
