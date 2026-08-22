import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movilsurtitela/domain/usecases/login_user.dart';
import 'package:movilsurtitela/domain/usecases/register_user.dart';
import 'package:movilsurtitela/domain/usecases/logout_user.dart';
import 'package:movilsurtitela/domain/usecases/get_profile.dart';
import 'package:movilsurtitela/core/storage_service.dart';
import 'package:movilsurtitela/core/api_client.dart';
import 'package:movilsurtitela/domain/entities/user.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUser loginUser;
  final RegisterUser registerUser;
  final LogoutUser logoutUser;
  final GetProfile getProfile;
  final StorageService storageService;
  final ApiClient apiClient;

  AuthBloc({
    required this.loginUser,
    required this.registerUser,
    required this.logoutUser,
    required this.getProfile,
    required this.storageService,
    required this.apiClient,
  }) : super(AuthInitial()) {
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
    on<AuthRegisterRequested>(_onRegisterRequested);
    on<AuthCheckStatusRequested>(_onCheckStatusRequested);
  }

  Future<void> _onLoginRequested(AuthLoginRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await loginUser(event.email, event.password);
      if (user != null) {
        await storageService.saveUserSession(user.toJson());
        emit(AuthAuthenticated(user));
      } else {
        emit(const AuthError('Usuario o contraseña incorrectos'));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onLogoutRequested(AuthLogoutRequested event, Emitter<AuthState> emit) async {
    try {
      await logoutUser();
    } catch (_) {}
    await storageService.clearSession();
    await apiClient.clearTokens();
    emit(AuthUnauthenticated());
  }

  Future<void> _onRegisterRequested(AuthRegisterRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final data = {
        'nombre': event.nombre,
        'email': event.email,
        'password': event.password,
        'rol': event.rol,
      };
      final user = await registerUser(data);
      if (user != null) {
        await storageService.saveUserSession(user.toJson());
        emit(AuthAuthenticated(user));
      } else {
        emit(const AuthError('Error al registrar usuario'));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onCheckStatusRequested(AuthCheckStatusRequested event, Emitter<AuthState> emit) async {
    final isLoggedIn = await storageService.isLoggedIn;
    if (isLoggedIn) {
      final session = await storageService.getUserSession();
      final role = session['role'];
      final userRole = role != null
          ? UserRole.values.firstWhere(
              (e) => e.name == role,
              orElse: () => UserRole.asesor,
            )
          : UserRole.asesor;
      final user = User(
        id: session['id'] ?? '',
        name: session['name'] ?? '',
        email: session['email'] ?? '',
        role: userRole,
        phone: session['phone'] ?? '',
      );
      emit(AuthAuthenticated(user));
    } else {
      emit(AuthUnauthenticated());
    }
  }
}