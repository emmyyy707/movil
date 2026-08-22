import 'package:movilsurtitela/data/datasources/notifications_datasource.dart';
import 'package:movilsurtitela/domain/repositories/notifications_repository.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  final NotificationsRemoteDataSource remoteDataSource;

  NotificationsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<dynamic>> getNotifications({bool? leida}) async {
    return await remoteDataSource.getNotifications(leida: leida);
  }

  @override
  Future<dynamic> markAsRead(String id) async {
    return await remoteDataSource.markAsRead(id);
  }
}
