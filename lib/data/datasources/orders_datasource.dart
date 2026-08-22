import 'package:movilsurtitela/core/api_client.dart';
import 'package:movilsurtitela/data/models/pedido_model.dart';
import 'package:movilsurtitela/domain/entities/pedido.dart';

abstract class OrdersRemoteDataSource {
  Future<List<PedidoModel>> getOrders({Map<String, dynamic>? filters});
  Future<PedidoModel> getOrder(String id);
  Future<PedidoModel> createOrder(Map<String, dynamic> data);
  Future<PedidoModel> updateOrderStatus(String id, Map<String, dynamic> data);
  Future<void> assignDelivery(String id, Map<String, dynamic> data);
}

class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  final ApiClient apiClient;

  OrdersRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<PedidoModel>> getOrders({Map<String, dynamic>? filters}) async {
    final data = await apiClient.get('orders', queryParameters: filters);
    final items = data['items'] as List<dynamic>? ?? data as List<dynamic>;
    return items.map((json) => PedidoModel.fromJson(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<PedidoModel> getOrder(String id) async {
    final data = await apiClient.get('orders/$id');
    return PedidoModel.fromJson(data);
  }

  @override
  Future<PedidoModel> createOrder(Map<String, dynamic> data) async {
    final response = await apiClient.post('orders', data);
    return PedidoModel.fromJson(response);
  }

  @override
  Future<PedidoModel> updateOrderStatus(String id, Map<String, dynamic> data) async {
    final response = await apiClient.patch('orders/$id/status', data);
    return PedidoModel.fromJson(response);
  }

  @override
  Future<void> assignDelivery(String id, Map<String, dynamic> data) async {
    await apiClient.post('orders/$id/domiciliario', data);
  }
}
