import 'package:movilsurtitela/domain/entities/user.dart';
import 'package:movilsurtitela/domain/repositories/auth_repository.dart';

class RegisterUser {
  final AuthRepository authRepository;

  RegisterUser(this.authRepository);

  Future<User?> call(Map<String, dynamic> data) async {
    try {
      final response = await authRepository.register(data);
      return User(
        id: response.user.id,
        name: response.user.nombre,
        email: response.user.email,
        role: _parseRole(response.user.rol),
        phone: response.user.telefono ?? '',
      );
    } catch (e) {
      return null;
    }
  }

  static UserRole _parseRole(String role) {
    final normalized = role.toUpperCase();
    switch (normalized) {
      case 'ADMIN':
        return UserRole.admin;
      case 'ASESOR':
        return UserRole.asesor;
      case 'DOMICILIARIO':
        return UserRole.repartidor;
      default:
        return UserRole.asesor;
    }
  }
}