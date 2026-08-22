import 'package:movilsurtitela/domain/entities/user.dart';
import 'package:movilsurtitela/data/models/auth_response.dart';

abstract class AuthRepository {
  Future<AuthResponse> login(String email, String password);
  Future<AuthResponse> register(Map<String, dynamic> data);
  Future<AuthResponse> refreshToken(String refreshToken);
  Future<void> logout();
  Future<AuthUser> getProfile();
}
