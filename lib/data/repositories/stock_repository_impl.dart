import 'package:movilsurtitela/data/datasources/stock_datasource.dart';
import 'package:movilsurtitela/domain/repositories/stock_repository.dart';

class StockRepositoryImpl implements StockRepository {
  final StockRemoteDataSource remoteDataSource;

  StockRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<dynamic>> getSuppliers() async {
    return await remoteDataSource.getSuppliers();
  }

  @override
  Future<List<dynamic>> getRawMaterials() async {
    return await remoteDataSource.getRawMaterials();
  }

  @override
  Future<List<dynamic>> getMovements({Map<String, dynamic>? filters}) async {
    return await remoteDataSource.getMovements(filters: filters);
  }

  @override
  Future<List<dynamic>> getStockAlerts() async {
    return await remoteDataSource.getStockAlerts();
  }

  @override
  Future<dynamic> createSupplier(Map<String, dynamic> data) async {
    return await remoteDataSource.createSupplier(data);
  }

  @override
  Future<dynamic> createRawMaterial(Map<String, dynamic> data) async {
    return await remoteDataSource.createRawMaterial(data);
  }

  @override
  Future<dynamic> registerMovement(Map<String, dynamic> data) async {
    return await remoteDataSource.registerMovement(data);
  }
}
