import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movilsurtitela/domain/entities/user.dart';
import 'package:movilsurtitela/domain/entities/domicilio.dart';
import 'package:movilsurtitela/utils/app_colors.dart';
import 'package:movilsurtitela/utils/formatters.dart';
import 'package:movilsurtitela/presentation/blocs/deliveries/deliveries_bloc.dart';
import 'package:movilsurtitela/presentation/pages/repartidor/repartidor_entregas_pendientes_screen.dart';
import 'package:movilsurtitela/presentation/pages/repartidor/entregas_completadas_screen.dart';
import 'package:movilsurtitela/presentation/pages/repartidor/devoluciones_screen.dart';
import 'package:movilsurtitela/presentation/pages/repartidor/repartidor_perfil_screen.dart';

class RepartidorDashboardScreen extends StatefulWidget {
  final User user;
  final VoidCallback onLogout;
  final VoidCallback onThemeToggle;
  final bool isDarkMode;

  const RepartidorDashboardScreen({
    super.key,
    required this.user,
    required this.onLogout,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  @override
  State<RepartidorDashboardScreen> createState() => _RepartidorDashboardScreenState();
}

class _RepartidorDashboardScreenState extends State<RepartidorDashboardScreen> {
  int _selectedIndex = 0;
  bool _isAvailable = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DeliveriesBloc>().add(const DeliveriesLoadRequested());
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;
    final colors = isDark ? AppColors.dark : AppColors.light;

    return Scaffold(
      backgroundColor: colors.background,
      body: SingleChildScrollView(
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
            _buildEstadoDiaCard(colors, isDark),
            const SizedBox(height: 24),
            _buildMetricsCards(colors, isDark),
            const SizedBox(height: 24),
            _buildQuickActions(colors, isDark),
          ],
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
                'Repartidor',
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

  Widget _buildEstadoDiaCard(dynamic colors, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _isAvailable
              ? [Colors.green.shade400, Colors.green.shade600]
              : [Colors.grey.shade400, Colors.grey.shade600],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _isAvailable ? 'Disponible' : 'No disponible',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _isAvailable ? 'Recibiendo entregas' : 'Fuera de servicio',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: _isAvailable,
            onChanged: (value) {
              setState(() {
                _isAvailable = value;
              });
            },
            activeColor: Colors.white,
            activeTrackColor: Colors.white30,
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsCards(dynamic colors, bool isDark) {
    return BlocBuilder<DeliveriesBloc, DeliveriesState>(
      builder: (context, state) {
        int pendientes = 0;
        int completadas = 0;
        if (state is DeliveriesLoaded) {
          final domicilios = state.domicilios;
          pendientes = domicilios.where((d) => d.estado == EstadoDomicilio.pendiente || d.estado == EstadoDomicilio.enCamino).length;
          completadas = domicilios.where((d) => d.estado == EstadoDomicilio.entregado).length;
        }
        return Row(
          children: [
            Expanded(child: _buildMetricCard('Pendientes', '$pendientes', Icons.pending_actions, colors)),
            const SizedBox(width: 12),
            Expanded(child: _buildMetricCard('Completadas', '$completadas', Icons.check_circle, colors)),
            const SizedBox(width: 12),
            Expanded(child: _buildMetricCard('Fallidas', '0', Icons.cancel, colors)),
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
          'Acciones',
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
              child: _buildActionCard(Icons.pending_actions, 'Entregas pendientes', colors, () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const RepartidorEntregasPendientesScreen()));
              }),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionCard(Icons.check_circle, 'Completadas', colors, () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => EntregasCompletadasScreen(isDarkMode: widget.isDarkMode)));
              }),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionCard(Icons.assignment_return, 'Devoluciones', colors, () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => DevolucionesScreen(isDarkMode: widget.isDarkMode)));
              }),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(IconData icon, String label, dynamic colors, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.border),
        ),
        child: Column(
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

  Widget _buildBottomNavigation(dynamic colors, bool isDark) {
    return BottomNavigationBar(
      backgroundColor: colors.surface,
      selectedItemColor: colors.primary,
      unselectedItemColor: colors.textSecondary,
      type: BottomNavigationBarType.fixed,
      currentIndex: _selectedIndex,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
        BottomNavigationBarItem(icon: Icon(Icons.pending_actions), label: 'Entregas'),
        BottomNavigationBarItem(icon: Icon(Icons.check_circle), label: 'Completadas'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
      ],
      onTap: (index) {
        setState(() => _selectedIndex = index);
        if (index == 1) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const RepartidorEntregasPendientesScreen()));
        } else if (index == 2) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => EntregasCompletadasScreen(isDarkMode: widget.isDarkMode)));
        } else if (index == 3) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => RepartidorPerfilScreen(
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
