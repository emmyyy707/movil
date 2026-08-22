import 'package:movilsurtitela/domain/entities/domicilio.dart';

abstract class DeliveriesRepository {
  Future<List<Domicilio>> getDeliveries({Map<String, dynamic>? filters});
  Future<Domicilio> getDelivery(String id);
  Future<Domicilio> updateDeliveryStatus(String id, Map<String, dynamic> data);
  Future<Domicilio> assignDelivery(String id, Map<String, dynamic> data);
}
