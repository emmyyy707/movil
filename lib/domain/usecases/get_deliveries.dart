import 'package:movilsurtitela/domain/entities/domicilio.dart';
import 'package:movilsurtitela/domain/repositories/deliveries_repository.dart';

class GetDeliveries {
  final DeliveriesRepository deliveriesRepository;

  GetDeliveries(this.deliveriesRepository);

  Future<List<Domicilio>> call({Map<String, dynamic>? filters}) async {
    return await deliveriesRepository.getDeliveries(filters: filters);
  }
}
