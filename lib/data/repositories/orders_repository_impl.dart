import 'package:movilsurtitela/data/datasources/orders_datasource.dart';
import 'package:movilsurtitela/data/models/pedido_model.dart';
import 'package:movilsurtitela/domain/entities/pedido.dart';
import 'package:movilsurtitela/domain/repositories/orders_repository.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  final OrdersRemoteDataSource remoteDataSource;

  OrdersRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Pedido>> getOrders({Map<String, dynamic>? filters}) async {
    final models = await remoteDataSource.getOrders(filters: filters);
    return models;
  }

  @override
  Future<Pedido> getOrder(String id) async {
    return await remoteDataSource.getOrder(id);
  }

  @override
  Future<Pedido> createOrder(Map<String, dynamic> data) async {
    return await remoteDataSource.createOrder(data);
  }

  @override
  Future<Pedido> updateOrderStatus(String id, Map<String, dynamic> data) async {
    return await remoteDataSource.updateOrderStatus(id, data);
  }

  @override
  Future<void> assignDelivery(String id, Map<String, dynamic> data) async {
    return await remoteDataSource.assignDelivery(id, data);
  }
}
