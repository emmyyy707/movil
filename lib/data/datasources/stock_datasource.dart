import 'package:movilsurtitela/core/api_client.dart';

abstract class StockRemoteDataSource {
  Future<List<dynamic>> getSuppliers();
  Future<List<dynamic>> getRawMaterials();
  Future<List<dynamic>> getMovements({Map<String, dynamic>? filters});
  Future<List<dynamic>> getStockAlerts();
  Future<dynamic> createSupplier(Map<String, dynamic> data);
  Future<dynamic> createRawMaterial(Map<String, dynamic> data);
  Future<dynamic> registerMovement(Map<String, dynamic> data);
}

class StockRemoteDataSourceImpl implements StockRemoteDataSource {
  final ApiClient apiClient;

  StockRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<dynamic>> getSuppliers() async {
    final data = await apiClient.get('stock/suppliers');
    final items = data['items'] as List<dynamic>? ?? data as List<dynamic>;
    return items;
  }

  @override
  Future<List<dynamic>> getRawMaterials() async {
    final data = await apiClient.get('stock/raw-materials');
    final items = data['items'] as List<dynamic>? ?? data as List<dynamic>;
    return items;
  }

  @override
  Future<List<dynamic>> getMovements({Map<String, dynamic>? filters}) async {
    final data = await apiClient.get('stock/movements', queryParameters: filters);
    final items = data['items'] as List<dynamic>? ?? data as List<dynamic>;
    return items;
  }

  @override
  Future<List<dynamic>> getStockAlerts() async {
    final data = await apiClient.get('stock/alerts');
    final items = data['items'] as List<dynamic>? ?? data as List<dynamic>;
    return items;
  }

  @override
  Future<dynamic> createSupplier(Map<String, dynamic> data) async {
    return await apiClient.post('stock/suppliers', data);
  }

  @override
  Future<dynamic> createRawMaterial(Map<String, dynamic> data) async {
    return await apiClient.post('stock/raw-materials', data);
  }

  @override
  Future<dynamic> registerMovement(Map<String, dynamic> data) async {
    return await apiClient.post('stock/movements', data);
  }
}
