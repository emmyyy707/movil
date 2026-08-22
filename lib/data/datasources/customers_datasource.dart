import 'package:movilsurtitela/core/api_client.dart';
import 'package:movilsurtitela/data/models/cliente_model.dart';
import 'package:movilsurtitela/domain/entities/cliente.dart';

abstract class CustomersRemoteDataSource {
  Future<List<ClienteModel>> getCustomers();
  Future<ClienteModel> getCustomer(String id);
  Future<ClienteModel> createCustomer(Map<String, dynamic> data);
  Future<ClienteModel> updateCustomer(String id, Map<String, dynamic> data);
  Future<void> deleteCustomer(String id);
}

class CustomersRemoteDataSourceImpl implements CustomersRemoteDataSource {
  final ApiClient apiClient;

  CustomersRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<ClienteModel>> getCustomers() async {
    final data = await apiClient.get('customers');
    final items = data['items'] as List<dynamic>? ?? data as List<dynamic>;
    return items.map((json) => ClienteModel.fromJson(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<ClienteModel> getCustomer(String id) async {
    final data = await apiClient.get('customers/$id');
    return ClienteModel.fromJson(data);
  }

  @override
  Future<ClienteModel> createCustomer(Map<String, dynamic> data) async {
    final response = await apiClient.post('customers', data);
    return ClienteModel.fromJson(response);
  }

  @override
  Future<ClienteModel> updateCustomer(String id, Map<String, dynamic> data) async {
    final response = await apiClient.patch('customers/$id', data);
    return ClienteModel.fromJson(response);
  }

  @override
  Future<void> deleteCustomer(String id) async {
    await apiClient.delete('customers/$id');
  }
}
