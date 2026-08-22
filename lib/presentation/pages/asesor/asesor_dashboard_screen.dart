import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:movilsurtitela/domain/entities/user.dart';
import 'package:movilsurtitela/domain/entities/pedido.dart';
import 'package:movilsurtitela/utils/app_colors.dart';
import 'package:movilsurtitela/utils/formatters.dart';
import 'package:movilsurtitela/presentation/blocs/catalog/catalog_bloc.dart';
import 'package:movilsurtitela/presentation/blocs/orders/orders_bloc.dart';
import 'package:movilsurtitela/presentation/pages/asesor/asesor_catalogo_screen.dart';
import 'package:movilsurtitela/presentation/pages/asesor/asesor_perfil_screen.dart';
import 'package:movilsurtitela/presentation/pages/asesor/asesor_pedidos_screen.dart';

class AsesorDashboardScreen extends StatefulWidget {
  final User user;
  final VoidCallback onLogout;
  final VoidCallback onThemeToggle;
  final bool isDarkMode;

  const AsesorDashboardScreen({
    super.key,
    required this.user,
    required this.onLogout,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  @override
  State<AsesorDashboardScreen> createState() => _AsesorDashboardScreenState();
}

class _AsesorDashboardScreenState extends State<AsesorDashboardScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OrdersBloc>().add(const OrdersLoadRequested());
      context.read<CatalogBloc>().add(const CatalogLoadRequested());
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;
    final colors = isDark ? AppColors.dark : AppColors.light;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
              const SizedBox(height: 16),
              _buildHeader(colors, isDark),
              const SizedBox(height: 24),
              _buildMetricsCards(colors, isDark),
              const SizedBox(height: 24),
              _buildSalesChart(colors, isDark),
              const SizedBox(height: 24),
              _buildQuickActions(colors, isDark),
              const SizedBox(height: 24),
              _buildRecentActivity(colors, isDark),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(colors, isDark),
    );
  }

  Widget _buildHeader(dynamic colors, bool isDark) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hola, ${widget.user.name.split(' ').first}',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: colors.text,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Asesor de Ventas',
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
    );
  }

  Widget _buildMetricsCards(dynamic colors, bool isDark) {
    return BlocBuilder<OrdersBloc, OrdersState>(
      builder: (context, state) {
        int pedidosActivos = 0;
        double ventas = 0;
        if (state is OrdersLoaded) {
          pedidosActivos = state.pedidos.where((p) => p.estado != EstadoPedido.entregado && p.estado != EstadoPedido.cancelado).length;
          ventas = state.pedidos.fold(0.0, (sum, p) => sum + p.total);
        }
        return Row(
          children: [
            Expanded(child: _buildMetricCard('Ventas', Formatters.formatCurrency(ventas), Icons.attach_money, colors)),
            const SizedBox(width: 12),
            Expanded(child: _buildMetricCard('Pedidos', '$pedidosActivos', Icons.shopping_bag, colors)),
            const SizedBox(width: 12),
            Expanded(child: _buildMetricCard('Clientes', '--', Icons.people, colors)),
          ],
        );
      },
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon, dynamic colors) {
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
              fontSize: 18,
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

  Widget _buildSalesChart(dynamic colors, bool isDark) {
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
          Text(
            'Ventas recientes',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: colors.text,
            ),
          ),
          const SizedBox(height: 16),
          BlocBuilder<OrdersBloc, OrdersState>(
            builder: (context, state) {
              if (state is OrdersLoaded && state.pedidos.isNotEmpty) {
                final sorted = state.pedidos.take(7).toList();
                return SizedBox(
                  height: 200,
                  child: BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceAround,
                      barTouchData: BarTouchData(enabled: false),
                      titlesData: FlTitlesData(
                        show: true,
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, _) {
                              if (value.toInt() >= 0 && value.toInt() < sorted.length) {
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Text(
                                    'P${value.toInt() + 1}',
                                    style: TextStyle(fontSize: 10, color: colors.textSecondary),
                                  ),
                                );
                              }
                              return const Text('');
                            },
                          ),
                        ),
                        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                      borderData: FlBorderData(show: false),
                      barGroups: sorted.asMap().entries.map((entry) {
                        final index = entry.key;
                        final pedido = entry.value;
                        return BarChartGroupData(
                          x: index,
                          barRods: [
                            BarChartRodData(
                              toY: pedido.total / 100000,
                              color: colors.primary,
                              width: 16,
                              borderRadius: const BorderRadius.all(Radius.circular(4)),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                );
              }
              return const Center(child: Text('Sin datos'));
            },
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
          'Accesos rápidos',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: colors.text,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildQuickActionCard(Icons.list_alt, 'Mis Pedidos', colors, () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => AsesorPedidosScreen(isDarkMode: widget.isDarkMode)));
              }),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActionCard(IconData icon, String label, dynamic colors, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.border),
        ),
        child: Row(
          children: [
            Icon(icon, color: colors.primary, size: 24),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: colors.text,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivity(dynamic colors, bool isDark) {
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

  Widget _buildBottomNavigation(dynamic colors, bool isDark) {
    return BottomNavigationBar(
      backgroundColor: colors.surface,
      selectedItemColor: colors.primary,
      unselectedItemColor: colors.textSecondary,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Pedidos'),
        BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Catálogo'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
      ],
      currentIndex: _selectedIndex,
      onTap: (index) {
        setState(() => _selectedIndex = index);
        if (index == 1) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => AsesorPedidosScreen(isDarkMode: widget.isDarkMode)));
        } else if (index == 2) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const AsesorCatalogoScreen()));
        } else if (index == 3) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => AsesorPerfilScreen(
            user: widget.user,
            onLogout: widget.onLogout,
            onThemeToggle: widget.onThemeToggle,
            isDarkMode: widget.isDarkMode,
          )));
        }
      },
    );
  }
}
