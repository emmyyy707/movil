import 'package:movilsurtitela/data/datasources/production_datasource.dart';
import 'package:movilsurtitela/domain/repositories/production_repository.dart';

class ProductionRepositoryImpl implements ProductionRepository {
  final ProductionRemoteDataSource remoteDataSource;

  ProductionRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<dynamic>> getProductionOrders({Map<String, dynamic>? filters}) async {
    return await remoteDataSource.getProductionOrders(filters: filters);
  }

  @override
  Future<dynamic> createProductionOrder(Map<String, dynamic> data) async {
    return await remoteDataSource.createProductionOrder(data);
  }

  @override
  Future<dynamic> updateProgress(String id, Map<String, dynamic> data) async {
    return await remoteDataSource.updateProgress(id, data);
  }

  @override
  Future<dynamic> completeProduction(String id) async {
    return await remoteDataSource.completeProduction(id);
  }

  @override
  Future<List<dynamic>> getWorkshops() async {
    return await remoteDataSource.getWorkshops();
  }

  @override
  Future<dynamic> createWorkshop(Map<String, dynamic> data) async {
    return await remoteDataSource.createWorkshop(data);
  }
}
