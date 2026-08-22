import 'package:movilsurtitela/domain/entities/user.dart';
import 'package:movilsurtitela/domain/repositories/auth_repository.dart';

class GetProfile {
  final AuthRepository authRepository;

  GetProfile(this.authRepository);

  Future<User?> call() async {
    try {
      final userData = await authRepository.getProfile();
      return User(
        id: userData.id,
        name: userData.nombre,
        email: userData.email,
        role: _parseRole(userData.rol),
        phone: userData.telefono ?? '',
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