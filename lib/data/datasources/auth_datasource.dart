import 'package:movilsurtitela/core/api_client.dart';
import 'package:movilsurtitela/data/models/auth_response.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponse> login(String email, String password);
  Future<AuthResponse> register(Map<String, dynamic> data);
  Future<AuthResponse> refreshToken(String refreshToken);
  Future<void> logout();
  Future<AuthUser> getProfile();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl(this.apiClient);

  @override
  Future<AuthResponse> login(String email, String password) async {
    final data = await apiClient.post('auth/login', {
      'email': email,
      'password': password,
    });
    return AuthResponse.fromJson(data);
  }

  @override
  Future<AuthResponse> register(Map<String, dynamic> data) async {
    final response = await apiClient.post('auth/register', data);
    return AuthResponse.fromJson(response);
  }

  @override
  Future<AuthResponse> refreshToken(String refreshToken) async {
    final data = await apiClient.post('auth/refresh', {
      'refreshToken': refreshToken,
    });
    return AuthResponse.fromJson(data);
  }

  @override
  Future<void> logout() async {
    try {
      await apiClient.post('auth/logout', {});
    } catch (_) {}
  }

  @override
  Future<AuthUser> getProfile() async {
    final data = await apiClient.get('auth/me');
    return AuthUser.fromJson(data);
  }
}
