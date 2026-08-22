import 'package:movilsurtitela/data/datasources/customers_datasource.dart';
import 'package:movilsurtitela/data/models/cliente_model.dart';
import 'package:movilsurtitela/domain/entities/cliente.dart';
import 'package:movilsurtitela/domain/repositories/customers_repository.dart';

class CustomersRepositoryImpl implements CustomersRepository {
  final CustomersRemoteDataSource remoteDataSource;

  CustomersRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Cliente>> getCustomers() async {
    final models = await remoteDataSource.getCustomers();
    return models;
  }

  @override
  Future<Cliente> getCustomer(String id) async {
    return await remoteDataSource.getCustomer(id);
  }

  @override
  Future<Cliente> createCustomer(Map<String, dynamic> data) async {
    return await remoteDataSource.createCustomer(data);
  }

  @override
  Future<Cliente> updateCustomer(String id, Map<String, dynamic> data) async {
    return await remoteDataSource.updateCustomer(id, data);
  }

  @override
  Future<void> deleteCustomer(String id) async {
    return await remoteDataSource.deleteCustomer(id);
  }
}
