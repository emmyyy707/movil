import 'package:movilsurtitela/data/datasources/auth_datasource.dart';
import 'package:movilsurtitela/data/models/auth_response.dart';
import 'package:movilsurtitela/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<AuthResponse> login(String email, String password) async {
    return await remoteDataSource.login(email, password);
  }

  @override
  Future<AuthResponse> register(Map<String, dynamic> data) async {
    return await remoteDataSource.register(data);
  }

  @override
  Future<AuthResponse> refreshToken(String refreshToken) async {
    return await remoteDataSource.refreshToken(refreshToken);
  }

  @override
  Future<void> logout() async {
    return await remoteDataSource.logout();
  }

  @override
  Future<AuthUser> getProfile() async {
    return await remoteDataSource.getProfile();
  }
}
