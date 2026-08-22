import 'package:movilsurtitela/domain/entities/pedido.dart';
import 'package:movilsurtitela/domain/repositories/orders_repository.dart';

class GetOrders {
  final OrdersRepository ordersRepository;

  GetOrders(this.ordersRepository);

  Future<List<Pedido>> call({Map<String, dynamic>? filters}) async {
    return await ordersRepository.getOrders(filters: filters);
  }
}
