import 'package:movilsurtitela/core/api_client.dart';
import 'package:movilsurtitela/data/models/domicilio_model.dart';
import 'package:movilsurtitela/domain/entities/domicilio.dart';

abstract class DeliveriesRemoteDataSource {
  Future<List<DomicilioModel>> getDeliveries({Map<String, dynamic>? filters});
  Future<DomicilioModel> getDelivery(String id);
  Future<DomicilioModel> updateDeliveryStatus(String id, Map<String, dynamic> data);
  Future<DomicilioModel> assignDelivery(String id, Map<String, dynamic> data);
}

class DeliveriesRemoteDataSourceImpl implements DeliveriesRemoteDataSource {
  final ApiClient apiClient;

  DeliveriesRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<DomicilioModel>> getDeliveries({Map<String, dynamic>? filters}) async {
    final data = await apiClient.get('deliveries', queryParameters: filters);
    final items = data['items'] as List<dynamic>? ?? data as List<dynamic>;
    return items.map((json) => DomicilioModel.fromJson(json as Map<String, dynamic>)).toList();
  }

  @override
  Future<DomicilioModel> getDelivery(String id) async {
    final data = await apiClient.get('deliveries/$id');
    return DomicilioModel.fromJson(data);
  }

  @override
  Future<DomicilioModel> updateDeliveryStatus(String id, Map<String, dynamic> data) async {
    final response = await apiClient.patch('deliveries/$id/status', data);
    return DomicilioModel.fromJson(response);
  }

  @override
  Future<DomicilioModel> assignDelivery(String id, Map<String, dynamic> data) async {
    final response = await apiClient.patch('deliveries/$id/assign', data);
    return DomicilioModel.fromJson(response);
  }
}
