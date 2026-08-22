import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:movilsurtitela/core/storage_service.dart';
import 'package:movilsurtitela/core/api_client.dart';
import 'package:movilsurtitela/config/env_config.dart';
import 'package:movilsurtitela/data/datasources/auth_datasource.dart';
import 'package:movilsurtitela/data/datasources/catalog_datasource.dart';
import 'package:movilsurtitela/data/datasources/customers_datasource.dart';
import 'package:movilsurtitela/data/datasources/orders_datasource.dart';
import 'package:movilsurtitela/data/datasources/stock_datasource.dart';
import 'package:movilsurtitela/data/datasources/production_datasource.dart';
import 'package:movilsurtitela/data/datasources/deliveries_datasource.dart';
import 'package:movilsurtitela/data/datasources/notifications_datasource.dart';
import 'package:movilsurtitela/data/repositories/auth_repository_impl.dart';
import 'package:movilsurtitela/data/repositories/catalog_repository_impl.dart';
import 'package:movilsurtitela/data/repositories/customers_repository_impl.dart';
import 'package:movilsurtitela/data/repositories/orders_repository_impl.dart';
import 'package:movilsurtitela/data/repositories/stock_repository_impl.dart';
import 'package:movilsurtitela/data/repositories/production_repository_impl.dart';
import 'package:movilsurtitela/data/repositories/deliveries_repository_impl.dart';
import 'package:movilsurtitela/data/repositories/notifications_repository_impl.dart';
import 'package:movilsurtitela/domain/repositories/auth_repository.dart';
import 'package:movilsurtitela/domain/repositories/catalog_repository.dart';
import 'package:movilsurtitela/domain/repositories/customers_repository.dart';
import 'package:movilsurtitela/domain/repositories/orders_repository.dart';
import 'package:movilsurtitela/domain/repositories/stock_repository.dart';
import 'package:movilsurtitela/domain/repositories/production_repository.dart';
import 'package:movilsurtitela/domain/repositories/deliveries_repository.dart';
import 'package:movilsurtitela/domain/repositories/notifications_repository.dart';
import 'package:movilsurtitela/domain/usecases/login_user.dart';
import 'package:movilsurtitela/domain/usecases/register_user.dart';
import 'package:movilsurtitela/domain/usecases/refresh_token.dart';
import 'package:movilsurtitela/domain/usecases/logout_user.dart';
import 'package:movilsurtitela/domain/usecases/get_profile.dart';
import 'package:movilsurtitela/domain/usecases/get_catalog.dart';
import 'package:movilsurtitela/domain/usecases/get_customers.dart';
import 'package:movilsurtitela/domain/usecases/get_orders.dart';
import 'package:movilsurtitela/domain/usecases/get_deliveries.dart';
import 'package:movilsurtitela/presentation/blocs/auth/auth_bloc.dart';
import 'package:movilsurtitela/presentation/blocs/catalog/catalog_bloc.dart';
import 'package:movilsurtitela/presentation/blocs/customers/customers_bloc.dart';
import 'package:movilsurtitela/presentation/blocs/orders/orders_bloc.dart';
import 'package:movilsurtitela/presentation/blocs/deliveries/deliveries_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  try {
    final response = await http.get(Uri.parse('${EnvConfig.apiBaseUrl}${EnvConfig.apiPrefix}health')).timeout(const Duration(seconds: 2));
    if (response.statusCode != 200) {
    }
  } catch (_) {
  }

  sl.registerLazySingleton(() => StorageService());

  final apiClient = ApiClient();
  await apiClient.init();
  sl.registerLazySingleton(() => apiClient);

  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<CatalogRemoteDataSource>(() => CatalogRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<CustomersRemoteDataSource>(() => CustomersRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<OrdersRemoteDataSource>(() => OrdersRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<StockRemoteDataSource>(() => StockRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<ProductionRemoteDataSource>(() => ProductionRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<DeliveriesRemoteDataSource>(() => DeliveriesRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<NotificationsRemoteDataSource>(() => NotificationsRemoteDataSourceImpl(sl()));

  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<CatalogRepository>(() => CatalogRepositoryImpl(sl()));
  sl.registerLazySingleton<CustomersRepository>(() => CustomersRepositoryImpl(sl()));
  sl.registerLazySingleton<OrdersRepository>(() => OrdersRepositoryImpl(sl()));
  sl.registerLazySingleton<StockRepository>(() => StockRepositoryImpl(sl()));
  sl.registerLazySingleton<ProductionRepository>(() => ProductionRepositoryImpl(sl()));
  sl.registerLazySingleton<DeliveriesRepository>(() => DeliveriesRepositoryImpl(sl()));
  sl.registerLazySingleton<NotificationsRepository>(() => NotificationsRepositoryImpl(sl()));

  sl.registerLazySingleton(() => LoginUser(sl()));
  sl.registerLazySingleton(() => RegisterUser(sl()));
  sl.registerLazySingleton(() => RefreshToken(sl()));
  sl.registerLazySingleton(() => LogoutUser(sl()));
  sl.registerLazySingleton(() => GetProfile(sl()));
  sl.registerLazySingleton(() => GetCatalog(sl()));
  sl.registerLazySingleton(() => GetCustomers(sl()));
  sl.registerLazySingleton(() => GetOrders(sl()));
  sl.registerLazySingleton(() => GetDeliveries(sl()));

  sl.registerFactory(() => AuthBloc(
    loginUser: sl(),
    registerUser: sl(),
    logoutUser: sl(),
    getProfile: sl(),
    storageService: sl(),
    apiClient: sl(),
  ));
  sl.registerFactory(() => CatalogBloc(getCatalog: sl()));
  sl.registerFactory(() => CustomersBloc(getCustomers: sl()));
  sl.registerFactory(() => OrdersBloc(getOrders: sl()));
  sl.registerFactory(() => DeliveriesBloc(getDeliveries: sl()));

  sl.registerLazySingleton(() => http.Client());
}
