import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:movilsurtitela/providers/data_provider.dart';
import 'package:movilsurtitela/core/injection_container.dart';
import 'package:movilsurtitela/core/storage_service.dart';
import 'package:movilsurtitela/domain/entities/user.dart';
import 'package:movilsurtitela/utils/app_colors.dart';
import 'package:movilsurtitela/presentation/blocs/auth/auth_bloc.dart';
import 'package:movilsurtitela/presentation/blocs/catalog/catalog_bloc.dart';
import 'package:movilsurtitela/presentation/blocs/customers/customers_bloc.dart';
import 'package:movilsurtitela/presentation/blocs/orders/orders_bloc.dart';
import 'package:movilsurtitela/presentation/blocs/deliveries/deliveries_bloc.dart';
import 'package:movilsurtitela/presentation/pages/login_page.dart';
import 'package:movilsurtitela/presentation/pages/register_page.dart';
import 'package:movilsurtitela/presentation/pages/admin/admin_dashboard_screen.dart';
import 'package:movilsurtitela/presentation/pages/asesor/asesor_dashboard_screen.dart';
import 'package:movilsurtitela/presentation/pages/repartidor/repartidor_dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es_CO', null);
  await init();
  runApp(const SurticamisetasApp());
}

class SurticamisetasApp extends StatefulWidget {
  const SurticamisetasApp({super.key});

  @override
  State<SurticamisetasApp> createState() => _SurticamisetasAppState();
}

class _SurticamisetasAppState extends State<SurticamisetasApp> {
  bool _isDarkMode = false;
  User? _currentUser;
  bool _isLoggedIn = false;
  bool _isLoadingSession = true;

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final storage = sl<StorageService>();
    final loggedIn = await storage.isLoggedIn;
    if (loggedIn && mounted) {
      final session = await storage.getUserSession();
      final role = session['role'];
      final userRole = role != null
          ? UserRole.values.firstWhere(
              (e) => e.name == role,
              orElse: () => UserRole.asesor,
            )
          : UserRole.asesor;
      setState(() {
        _currentUser = User(
          id: session['id'] ?? '',
          name: session['name'] ?? '',
          email: session['email'] ?? '',
          role: userRole,
          phone: session['phone'] ?? '',
        );
        _isLoggedIn = true;
        _isLoadingSession = false;
      });
    } else if (mounted) {
      setState(() {
        _isLoadingSession = false;
      });
    }
  }

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  void _login(User user) async {
    final storage = sl<StorageService>();
    await storage.saveUserSession(user.toJson());
    if (mounted) {
      setState(() {
        _currentUser = user;
        _isLoggedIn = true;
      });
    }
  }

  void _logout() async {
    final storage = sl<StorageService>();
    await storage.clearSession();
    if (mounted) {
      setState(() {
        _currentUser = null;
        _isLoggedIn = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DataProvider()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>(create: (_) => sl<AuthBloc>()),
          BlocProvider<CatalogBloc>(create: (_) => sl<CatalogBloc>()),
          BlocProvider<CustomersBloc>(create: (_) => sl<CustomersBloc>()),
          BlocProvider<OrdersBloc>(create: (_) => sl<OrdersBloc>()),
          BlocProvider<DeliveriesBloc>(create: (_) => sl<DeliveriesBloc>()),
        ],
        child: MaterialApp(
          title: 'SurtiTelas',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: Brightness.light,
            primaryColor: const Color(0xFF2D2D2D),
            scaffoldBackgroundColor: const Color(0xFFFFFFFF),
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF2D2D2D),
              secondary: Color(0xFF666666),
              surface: Color(0xFFF5F5F5),
              error: Color(0xFFEF4444),
            ),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primaryColor: const Color(0xFFD4C5B0),
            scaffoldBackgroundColor: const Color(0xFF0A0A0A),
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFFD4C5B0),
              secondary: Color(0xFFA3A3A3),
              surface: Color(0xFF1A1A1A),
              error: Color(0xFFEF4444),
            ),
            useMaterial3: true,
          ),
          themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
          routes: {
            '/register': (context) => RegisterPage(
                  onThemeToggle: _toggleTheme,
                  isDarkMode: _isDarkMode,
                  onLogin: _login,
                ),
            '/login': (context) => LoginPage(
                  onThemeToggle: _toggleTheme,
                  isDarkMode: _isDarkMode,
                  onLogin: _login,
                ),
          },
          home: _isLoadingSession
              ? const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                )
              : _isLoggedIn && _currentUser != null
                  ? _buildDashboard(_currentUser!)
                  : LoginPage(
                      onThemeToggle: _toggleTheme,
                      isDarkMode: _isDarkMode,
                      onLogin: _login,
                    ),
        ),
      ),
    );
  }

  Widget _buildDashboard(User user) {
    if (user.role == UserRole.admin) {
      return AdminDashboardScreen(
        user: user,
        onLogout: _logout,
        onThemeToggle: _toggleTheme,
        isDarkMode: _isDarkMode,
      );
    }
    if (user.role == UserRole.repartidor) {
      return RepartidorDashboardScreen(
        user: user,
        onLogout: _logout,
        onThemeToggle: _toggleTheme,
        isDarkMode: _isDarkMode,
      );
    }
    return AsesorDashboardScreen(
      user: user,
      onLogout: _logout,
      onThemeToggle: _toggleTheme,
      isDarkMode: _isDarkMode,
    );
  }
}
