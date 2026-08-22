import 'package:movilsurtitela/core/api_client.dart';

abstract class NotificationsRemoteDataSource {
  Future<List<dynamic>> getNotifications({bool? leida});
  Future<dynamic> markAsRead(String id);
}

class NotificationsRemoteDataSourceImpl implements NotificationsRemoteDataSource {
  final ApiClient apiClient;

  NotificationsRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<dynamic>> getNotifications({bool? leida}) async {
    final queryParams = <String, dynamic>{};
    if (leida != null) queryParams['leida'] = leida.toString();
    final data = await apiClient.get('notifications', queryParameters: queryParams);
    final items = data['items'] as List<dynamic>? ?? data as List<dynamic>;
    return items;
  }

  @override
  Future<dynamic> markAsRead(String id) async {
    return await apiClient.patch('notifications/$id/read', {});
  }
}
