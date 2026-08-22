import 'package:movilsurtitela/core/api_client.dart';

abstract class ProductionRemoteDataSource {
  Future<List<dynamic>> getProductionOrders({Map<String, dynamic>? filters});
  Future<dynamic> createProductionOrder(Map<String, dynamic> data);
  Future<dynamic> updateProgress(String id, Map<String, dynamic> data);
  Future<dynamic> completeProduction(String id);
  Future<List<dynamic>> getWorkshops();
  Future<dynamic> createWorkshop(Map<String, dynamic> data);
}

class ProductionRemoteDataSourceImpl implements ProductionRemoteDataSource {
  final ApiClient apiClient;

  ProductionRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<dynamic>> getProductionOrders({Map<String, dynamic>? filters}) async {
    final data = await apiClient.get('production/orders', queryParameters: filters);
    final items = data['items'] as List<dynamic>? ?? data as List<dynamic>;
    return items;
  }

  @override
  Future<dynamic> createProductionOrder(Map<String, dynamic> data) async {
    return await apiClient.post('production/orders', data);
  }

  @override
  Future<dynamic> updateProgress(String id, Map<String, dynamic> data) async {
    return await apiClient.patch('production/orders/$id/progress', data);
  }

  @override
  Future<dynamic> completeProduction(String id) async {
    return await apiClient.post('production/orders/$id/complete', {});
  }

  @override
  Future<List<dynamic>> getWorkshops() async {
    final data = await apiClient.get('production/workshops');
    final items = data['items'] as List<dynamic>? ?? data as List<dynamic>;
    return items;
  }

  @override
  Future<dynamic> createWorkshop(Map<String, dynamic> data) async {
    return await apiClient.post('production/workshops', data);
  }
}
