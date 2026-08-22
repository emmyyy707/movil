import 'package:movilsurtitela/domain/entities/pedido.dart';

abstract class OrdersRepository {
  Future<List<Pedido>> getOrders({Map<String, dynamic>? filters});
  Future<Pedido> getOrder(String id);
  Future<Pedido> createOrder(Map<String, dynamic> data);
  Future<Pedido> updateOrderStatus(String id, Map<String, dynamic> data);
  Future<void> assignDelivery(String id, Map<String, dynamic> data);
}
