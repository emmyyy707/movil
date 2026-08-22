import 'package:movilsurtitela/core/api_client.dart';
import 'package:movilsurtitela/data/models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUsers();
  Future<UserModel?> getUserById(String id);
  Future<void> saveUser(UserModel user);
  Future<void> deleteUser(String id);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final ApiClient apiClient;

  UserRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<UserModel>> getUsers() async {
    final data = await apiClient.get('users');
    final items = data['items'] as List<dynamic>? ?? data as List<dynamic>;
    return items.map((json) => UserModel.fromJson(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<UserModel?> getUserById(String id) async {
    try {
      final data = await apiClient.get('users/$id');
      return UserModel.fromJson(data);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveUser(UserModel user) async {
    await apiClient.post('users', user.toJson());
  }

  @override
  Future<void> deleteUser(String id) async {
    await apiClient.delete('users/$id');
  }
}
