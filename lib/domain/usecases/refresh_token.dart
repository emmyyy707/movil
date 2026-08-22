import 'package:movilsurtitela/data/models/auth_response.dart';
import 'package:movilsurtitela/domain/repositories/auth_repository.dart';

class RefreshToken {
  final AuthRepository authRepository;

  RefreshToken(this.authRepository);

  Future<AuthResponse?> call(String refreshToken) async {
    try {
      return await authRepository.refreshToken(refreshToken);
    } catch (e) {
      return null;
    }
  }
}