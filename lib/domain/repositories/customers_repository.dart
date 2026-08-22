import 'package:movilsurtitela/domain/entities/cliente.dart';

abstract class CustomersRepository {
  Future<List<Cliente>> getCustomers();
  Future<Cliente> getCustomer(String id);
  Future<Cliente> createCustomer(Map<String, dynamic> data);
  Future<Cliente> updateCustomer(String id, Map<String, dynamic> data);
  Future<void> deleteCustomer(String id);
}
