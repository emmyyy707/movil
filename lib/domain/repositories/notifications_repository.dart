abstract class NotificationsRepository {
  Future<List<dynamic>> getNotifications({bool? leida});
  Future<dynamic> markAsRead(String id);
}
