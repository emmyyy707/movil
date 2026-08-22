import 'package:movilsurtitela/domain/entities/producto.dart';

abstract class CatalogRepository {
  Future<List<Producto>> getProducts({Map<String, dynamic>? filters});
  Future<Producto> getProduct(String id);
  Future<Producto> createProduct(Map<String, dynamic> data);
  Future<Producto> updateProduct(String id, Map<String, dynamic> data);
  Future<void> deleteProduct(String id);
  Future<List<dynamic>> getCategories();
}
