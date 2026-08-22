import 'package:movilsurtitela/data/datasources/catalog_datasource.dart';
import 'package:movilsurtitela/data/models/producto_model.dart';
import 'package:movilsurtitela/domain/entities/producto.dart';
import 'package:movilsurtitela/domain/repositories/catalog_repository.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  final CatalogRemoteDataSource remoteDataSource;

  CatalogRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Producto>> getProducts({Map<String, dynamic>? filters}) async {
    final models = await remoteDataSource.getProducts(filters: filters);
    return models;
  }

  @override
  Future<Producto> getProduct(String id) async {
    return await remoteDataSource.getProduct(id);
  }

  @override
  Future<Producto> createProduct(Map<String, dynamic> data) async {
    return await remoteDataSource.createProduct(data);
  }

  @override
  Future<Producto> updateProduct(String id, Map<String, dynamic> data) async {
    return await remoteDataSource.updateProduct(id, data);
  }

  @override
  Future<void> deleteProduct(String id) async {
    return await remoteDataSource.deleteProduct(id);
  }

  @override
  Future<List<dynamic>> getCategories() async {
    return await remoteDataSource.getCategories();
  }
}
