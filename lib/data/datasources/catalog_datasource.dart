import 'package:movilsurtitela/core/api_client.dart';
import 'package:movilsurtitela/data/models/producto_model.dart';
import 'package:movilsurtitela/domain/entities/producto.dart';

abstract class CatalogRemoteDataSource {
  Future<List<ProductoModel>> getProducts({Map<String, dynamic>? filters});
  Future<ProductoModel> getProduct(String id);
  Future<ProductoModel> createProduct(Map<String, dynamic> data);
  Future<ProductoModel> updateProduct(String id, Map<String, dynamic> data);
  Future<void> deleteProduct(String id);
  Future<List<dynamic>> getCategories();
}

class CatalogRemoteDataSourceImpl implements CatalogRemoteDataSource {
  final ApiClient apiClient;

  CatalogRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<ProductoModel>> getProducts({Map<String, dynamic>? filters}) async {
    final data = await apiClient.get('catalog/products', queryParameters: filters);
    final items = data['items'] as List<dynamic>? ?? data as List<dynamic>;
    return items.map((json) => ProductoModel.fromJson(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<ProductoModel> getProduct(String id) async {
    final data = await apiClient.get('catalog/products/$id');
    return ProductoModel.fromJson(data);
  }

  @override
  Future<ProductoModel> createProduct(Map<String, dynamic> data) async {
    final response = await apiClient.post('catalog/products', data);
    return ProductoModel.fromJson(response);
  }

  @override
  Future<ProductoModel> updateProduct(String id, Map<String, dynamic> data) async {
    final response = await apiClient.patch('catalog/products/$id', data);
    return ProductoModel.fromJson(response);
  }

  @override
  Future<void> deleteProduct(String id) async {
    await apiClient.delete('catalog/products/$id');
  }

  @override
  Future<List<dynamic>> getCategories() async {
    final data = await apiClient.get('catalog/categories');
    final items = data['items'] as List<dynamic>? ?? data as List<dynamic>;
    return items;
  }
}
