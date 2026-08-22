import 'package:movilsurtitela/data/datasources/deliveries_datasource.dart';
import 'package:movilsurtitela/data/models/domicilio_model.dart';
import 'package:movilsurtitela/domain/entities/domicilio.dart';
import 'package:movilsurtitela/domain/repositories/deliveries_repository.dart';

class DeliveriesRepositoryImpl implements DeliveriesRepository {
  final DeliveriesRemoteDataSource remoteDataSource;

  DeliveriesRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Domicilio>> getDeliveries({Map<String, dynamic>? filters}) async {
    final models = await remoteDataSource.getDeliveries(filters: filters);
    return models;
  }

  @override
  Future<Domicilio> getDelivery(String id) async {
    return await remoteDataSource.getDelivery(id);
  }

  @override
  Future<Domicilio> updateDeliveryStatus(String id, Map<String, dynamic> data) async {
    return await remoteDataSource.updateDeliveryStatus(id, data);
  }

  @override
  Future<Domicilio> assignDelivery(String id, Map<String, dynamic> data) async {
    return await remoteDataSource.assignDelivery(id, data);
  }
}
